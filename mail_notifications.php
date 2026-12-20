<?php
declare(strict_types=1);

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

require_once __DIR__ . "/vendor/autoload.php";

function sendCustomerNotification(
    string $email,
    string $subject,
    string $body
): bool {
    try {
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            error_log("Customer notification failed: Invalid recipient email.");
            return false;
        }

        $mailConfig = require __DIR__ . "/mail_config.php";

        // Validate SMTP configuration
        foreach (["host", "port", "username", "password", "encryption"] as $key) {
            if (!isset($mailConfig[$key]) || $mailConfig[$key] === "") {
                error_log("Customer notification failed: Missing SMTP setting: " . $key);
                return false;
            }
        }

        $mail = new PHPMailer(true);

        $mail->isSMTP();
        $mail->Host = $mailConfig["host"];
        $mail->SMTPAuth = true;
        $mail->Username = $mailConfig["username"];
        $mail->Password = $mailConfig["password"];
        $mail->Port = (int) $mailConfig["port"];

        $encryption = strtolower($mailConfig["encryption"]);

        if ($encryption === "ssl") {
            $mail->SMTPSecure = PHPMailer::ENCRYPTION_SMTPS;
        } elseif ($encryption === "tls") {
            $mail->SMTPSecure = PHPMailer::ENCRYPTION_STARTTLS;
        } elseif ($encryption === "none") {
            $mail->SMTPSecure = "";
            $mail->SMTPAutoTLS = false;
        } else {
            error_log("Customer notification failed: Unsupported encryption.");
            return false;
        }

        $mail->Timeout = 20;
        $mail->CharSet = PHPMailer::CHARSET_UTF8;

        $mail->setFrom(
            $mailConfig["username"],
            "Lost and Found System"
        );

        $mail->addAddress($email);

        $mail->isHTML(false);
        $mail->Subject = $subject;
        $mail->Body = $body;

        $mail->send();

        return true;

    } catch (Throwable $error) {
        error_log(
            "Customer notification email failed: " .
            $error->getMessage()
        );

        return false;
    }
}
