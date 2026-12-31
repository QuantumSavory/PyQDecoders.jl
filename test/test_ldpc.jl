@testitem "ldpc belief propagation" begin
    using PyQDecoders: ldpc, np
    using PythonCall: PyArray

    # A flip of the middle bit violates both checks of the repetition code.
    H = np.array(UInt8[1 1 0; 0 1 1])
    syndrome = np.array(UInt8[1, 1])
    for decoder in (ldpc.BpDecoder, ldpc.BpOsdDecoder)
        d = decoder(H; max_iter=0, bp_method="minimum_sum", error_rate=0.0001)
        @test PyArray(d.decode(syndrome)) == [0, 1, 0]
    end
end
