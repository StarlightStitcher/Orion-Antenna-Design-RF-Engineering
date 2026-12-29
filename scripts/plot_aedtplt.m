function plot_aedtplt(filename)
%PLOT_AEDTPLT Parse and visualize node- or element-mapped Ansys field exports.
% This utility supports common Nodes/Elements/Values blocks in AEDTPLT text exports.

    fprintf('Loading %s...\n', filename);
    fid = fopen(filename, 'r');
    if fid == -1
        error('Cannot open file %s.', filename);
    end
    cleanup = onCleanup(@() fclose(fid));
    rawText = fread(fid, '*char')';
    clear cleanup

    %% Extract node coordinates
    nodeStart = regexp(rawText, 'Nodes\s*\(', 'end');
    if isempty(nodeStart)
        error('Nodes array not found.');
    end
    idx = nodeStart(1) + 1;
    nodeEndIdx = regexp(rawText(idx:end), '\)', 'once', 'start');
    nodesData = sscanf(strrep(rawText(idx:idx + nodeEndIdx - 2), ',', ' '), '%f');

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
    fprintf('Found %d nodes.\n', numNodes);

    %% Extract element connectivity when present
    elemStart = regexp(rawText, 'Elements\s*\(', 'end');
    hasElements = false;
    if ~isempty(elemStart)
        idx = elemStart(1) + 1;
        elemEndIdx = regexp(rawText(idx:end), '\)', 'once', 'start');
        elemData = sscanf(strrep(rawText(idx:idx + elemEndIdx - 2), ',', ' '), '%f');
        numElems = elemData(2);
        elemBlock = elemData(3:end);
        if mod(length(elemBlock), numElems) == 0
            conn = reshape(elemBlock, length(elemBlock) / numElems, numElems);
            nodesPerElem = size(conn, 1) - 5;
            nodeIndices = round(conn(6:end, :));
            nodeIndices = nodeIndices(:);
            if min(nodeIndices) == 0
                nodeIndices = nodeIndices + 1;
            end
            hasElements = true;
            fprintf('Found %d elements (%d nodes per element).\n', numElems, nodesPerElem);
        else
            warning('Mixed element types detected; element mapping is skipped.');
        end
    end

    %% Extract field values
    valStart = regexp(rawText, 'Values\s*\(', 'end');
    if isempty(valStart)
        valStart = regexp(rawText, 'Solution\s*\(', 'end');
    end
    if isempty(valStart)
        error('Values/Solution block not found.');
    end
    idx = valStart(1) + 1;
    valEndIdx = regexp(rawText(idx:end), '\)', 'once', 'start');
    valuesData = sscanf(strrep(rawText(idx:idx + valEndIdx - 2), ',', ' '), '%f');

    %% Map values to nodes
    finalValues = [];
    if length(valuesData) == numNodes
        finalValues = valuesData;
    elseif length(valuesData) - 1 == numNodes
        finalValues = valuesData(2:end);
    elseif length(valuesData) == numNodes * 2
        temp = reshape(valuesData, 2, [])';
        finalValues = hypot(temp(:,1), temp(:,2));
    elseif hasElements && length(valuesData) >= numElems * nodesPerElem
        numExpectedVals = numElems * nodesPerElem;
        vals = valuesData(end - numExpectedVals + 1:end);
        finalValues = accumarray(nodeIndices, vals, [numNodes 1], @mean, NaN);
    else
        error('Could not resolve node-to-value mapping for this export.');
    end

    %% Plot valid field values
    validIdx = ~isnan(finalValues);
    figure('Name', sprintf('Ansys field: %s', filename), NumberTitle='off');
    scatter3(nodes(validIdx,1), nodes(validIdx,2), nodes(validIdx,3), ...
        25, finalValues(validIdx), 'filled');
    cb = colorbar;
    ylabel(cb, 'Field magnitude');
    colormap('jet');
    title(sprintf('Field Plot: %s', filename), 'Interpreter', 'none');
    xlabel('X (mm)');
    ylabel('Y (mm)');
    zlabel('Z (mm)');
    axis equal;
    grid on;
end
