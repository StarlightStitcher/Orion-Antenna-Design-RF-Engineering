function plot_s11(filename)
%PLOT_S11 Plot an Ansys-exported S11 CSV file.
% The CSV is expected to contain Freq_GHz_ and dB_S_1_1____ columns.

    fprintf('Loading %s...\n', filename);
    S11 = readtable(filename, FileType="spreadsheet");
    S11 = renamevars(S11, ["Freq_GHz_", "dB_S_1_1____"], ...
        ["Freq_GHz", "dB_S11"]);

    fprintf('Found %d frequency points.\n', height(S11));
    figure("Name", sprintf("S11: %s", filename), NumberTitle="off");
    plot(S11.Freq_GHz, S11.dB_S11, LineWidth=2);
    xlabel("Frequency (GHz)");
    ylabel("Reflection coefficient (dB)");
    title("S_{11} Response");
    grid on;
end
