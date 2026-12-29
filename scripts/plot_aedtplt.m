function plot_aedtplt(filename)
    % plot_aedtplt(filename)
    % Reads Ansys .aedtplt files, handling both Node-mapped and Element-mapped data
    
    fprintf('Loading %s...\n', filename);
    fid = fopen(filename, 'r');
    if fid == -1, error('Cannot open file %s.', filename); end
    rawText = fread(fid, '*char')';
    fclose(fid);

    %% 1. Extract Nodes
    disp('Parsing Nodes (Coordinates)...');
    nodeStart = regexp(rawText, 'Nodes\s*\(', 'end');
    if isempty(nodeStart), error('Nodes array not found.'); end
    
    idx = nodeStart(1) + 1;
    nodeEndIdx = regexp(rawText(idx:end), '\)', 'once', 'start');
    nodesData = sscanf(strrep(rawText(idx : idx + nodeEndIdx - 2), ',', ' '), '%f');
    
    % Dynamically reshape based on divisibility
    if mod(length(nodesData), 3) == 0
        nodes = reshape(nodesData, 3, [])';
    elseif mod(length(nodesData) - 1, 3) == 0
        nodes = reshape(nodesData(2:end), 3, [])';
    elseif mod(length(nodesData), 4) == 0
        temp = reshape(nodesData, 4, [])';
        nodes = temp(:, 2:4);
    else
        error('Nodes format unrecognized.');
    end
    numNodes = size(nodes, 1);
    fprintf('  Found %d unique nodes.\n', numNodes);

    %% 2. Extract Elements (Connectivity)
    disp('Parsing Elements (Connectivity)...');
    elemStart = regexp(rawText, 'Elements\s*\(', 'end');
    hasElements = false;
    if ~isempty(elemStart)
        idx = elemStart(1) + 1;
        elemEndIdx = regexp(rawText(idx:end), '\)', 'once', 'start');
        elemData = sscanf(strrep(rawText(idx : idx + elemEndIdx - 2), ',', ' '), '%f');
        
        numElems = elemData(2); % Second value is always the element count
        elemBlock = elemData(3:end);
        stride = length(elemBlock) / numElems;
        
        if mod(length(elemBlock), numElems) == 0
            % Reshape into [Type, Prop1, Prop2, Prop3, NumNodes, Node1...NodeN]
            conn = reshape(elemBlock, stride, numElems);
            nodesPerElem = stride - 5; 
            
            % Extract just the node indices
            nodeIndices = conn(6:end, :);
            nodeIndices = round(nodeIndices(:)); 
            
            % Convert Ansys 0-based indices to MATLAB 1-based indexing
            if min(nodeIndices) == 0
                nodeIndices = nodeIndices + 1;
            end
            hasElements = true;
            fprintf('  Found %d elements (%d nodes per element).\n', numElems, nodesPerElem);
        else
            disp('  -> Mixed element types detected. Cannot vectorize easily.');
        end
    end

    %% 3. Extract Values
    disp('Parsing Values (Field Magnitudes)...');
    valStart = regexp(rawText, 'Values\s*\(', 'end');
    if isempty(valStart), valStart = regexp(rawText, 'Solution\s*\(', 'end'); end
    
    idx = valStart(1) + 1;
    valEndIdx = regexp(rawText(idx:end), '\)', 'once', 'start');
    valuesData = sscanf(strrep(rawText(idx : idx + valEndIdx - 2), ',', ' '), '%f');
    fprintf('  Found %d raw values.\n', length(valuesData));

    %% 4. Resolve the Node-to-Value Mapping
    finalValues = [];
    if length(valuesData) == numNodes
        finalValues = valuesData;
    elseif length(valuesData) - 1 == numNodes
        finalValues = valuesData(2:end);
    elseif length(valuesData) == numNodes * 2
        temp = reshape(valuesData, 2, [])';
        finalValues = sqrt(temp(:,1).^2 + temp(:,2).^2);
    elseif hasElements && length(valuesData) >= (numElems * nodesPerElem)
        disp('  Mapping discontinuous element values to global nodes...');
        
        % Extract exactly the trailing block of element values
        numExpectedVals = numElems * nodesPerElem;
        vals = valuesData(end - numExpectedVals + 1 : end); 
        
        % Average overlapping values at shared nodes
        finalValues = accumarray(nodeIndices, vals, [numNodes 1], @mean);
        
        % Mask out any nodes that weren't referenced by the element array
        isReferenced = accumarray(nodeIndices, 1, [numNodes 1]) > 0;
        finalValues(~isReferenced) = NaN;
    else
        warning('Could not resolve mapping. Node/Value mismatch.');
    end

    %% 5. Plotting
    if ~isempty(finalValues)
        disp('Generating 3D Scatter Plot...');
        figure('Name', sprintf('AEDT Plot: %s', filename), NumberTitle='off');
        
        % Filter out NaNs to keep the plot clean
        validIdx = ~isnan(finalValues);
        
        scatter3(nodes(validIdx,1), nodes(validIdx,2), nodes(validIdx,3), 25, finalValues(validIdx), 'filled');
        
        % Formatting the plot
        cb = colorbar;
        ylabel(cb, 'Field Magnitude');
        colormap('jet'); 
        
        title(sprintf('Field Plot: %s', filename), 'Interpreter', 'none');
        xlabel('X (mm)'); ylabel('Y (mm)'); zlabel('Z (mm)');
        axis equal; grid on;
    end

    % End
    disp('Done.');
    fprintf('-----------------------------------\n');
end