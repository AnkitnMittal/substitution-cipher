`timescale 1ns / 1ps

module tb_sub_cipher;
    reg  [7:0] plaintext;
    wire [7:0] ciphertext;
    wire [7:0] decrypted_text;
    
    sub_cipher UUT_encrypt (
        .data_in    (plaintext),
        .encrypt    (1'b1),
        .data_out   (ciphertext)
    );

    sub_cipher UUT_decrypt (
        .data_in    (ciphertext),
        .encrypt    (1'b0),
        .data_out   (decrypted_text)
    );

    initial begin
        $display("--- Starting S-Box Cipher Testbench ---");
        $display("Test goal: Verify Plaintext == Decrypt(Encrypt(Plaintext))");
        $monitor("Time=%0t | Plaintext: %h | Encrypted (Ciphertext): %h | Decrypted: %h",
                 $time, plaintext, ciphertext, decrypted_text);

        plaintext = 8'h3A;
        #10;
        check_result(8'h3A);

        plaintext = 8'h00;
        #10;
        check_result(8'h00);

        plaintext = 8'hFF;
        #10;
        check_result(8'hFF);
        
        plaintext = 8'h85;
        #10;
        check_result(8'h85);
        
        plaintext = 8'h4B;
        #10;
        check_result(8'h4B);

        $display("--- Testbench Finished ---");
        $finish;
    end

    task check_result (input [7:0] expected_pt);
        if (decrypted_text == expected_pt) begin
            $display("   -> SUCCESS: Plaintext %h correctly recovered.", expected_pt);
        end else begin
            $display("   -> !!! FAILURE: Plaintext %h NOT recovered. Got %h.", expected_pt, decrypted_text);
        end
    endtask

endmodule