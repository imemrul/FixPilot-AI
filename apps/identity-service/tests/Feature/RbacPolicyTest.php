<?php

it('documents separation of duties for critical remediation', function (): void {
    $config = require __DIR__ . '/../../app/Domain/rbac.php';
    expect($config['critical_remediation_requires_distinct_approver'])->toBeTrue();
});

