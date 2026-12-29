<?php

use Illuminate\Mail\Events\MessageSending;

// Use the normal Invoice Ninja application with a mail policy for this deployment.
$_ENV['APP_BASE_PATH'] ??= dirname(__DIR__);
$app = require '/opt/invoice-ninja-upstream/app.php';

$app->booted(function () use ($app): void {
    $app['events']->listen(MessageSending::class, function (MessageSending $event) use ($app): bool {
        $transport = $app['mail.manager']->createSymfonyTransport([
            'transport' => 'smtp',
            'host' => 'mailpit',
            'port' => 1025,
            'auto_tls' => false,
            'timeout' => 5,
        ]);
        $transport->send($event->message);

        // Prevent the originally selected mailer from delivering the message.
        return false;
    });
});

return $app;
