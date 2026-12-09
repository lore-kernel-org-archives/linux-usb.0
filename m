Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780748;
	b=q98TTzotkb6rnSMsEz/xWV62RcmFxvWwwCtBmteV0wZac6/HkPx7OFyJJhpOoE9jxyrR
	 wWO2eiPV8G9ZHWVDYpjd4yTzRg3O0scVVEet8bSnkX8BeXknZ9TxDBlptYKc2ZsA9meVo
	 p4dp3qTv8x5xNzh4c4cWiu3r0zKrb3V3D0i8KlUcVra/3X3TxZ7UgxI6vr51mVErHesmc
	 mjuSyMpH1cnxC99RSNC9VBVr/0FtH4qFOe4OE1iNUuwYA/ZkJjKaUkNb2fBgCiC6ZjMsJ
	 aNBbYz1fDvaIhfDy5LS/sbXOxKrj6j8MGa8JTxBMP6yUB/3cI4ZL2jLvUYRy87dIidg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P9WlMbDeMYyqM1VW8EmA+Kqb1OssxwuZ1i5ImcNvzCs=;
	b=DDZBtOB1OfTHm0ksBKCnbVov+Z4bQg7XebHJZ4wDOEToqiWA+geygYQrFl55gpPjO7GC
	 rKsA8ZKJ2WagbqxTDo4Gukcax97a6T1ZyqMHg5SAav57w0jKBc0YSjY23j05dI2t7CC32
	 IVx5Hf9bk/781GM/0qYPpUOEaeYEtAsuNRIvWrcabg+pq+ovlgaVu8tkwtjwvtICBb9/y
	 5uE0u7iPF92Tr3FR9HHK7+9gyGZjZmxGRpCICQt0nNQMSOo/yY26eZSrNBMsyAROaFayk
	 OoTI3r2t1nIdDE+6sm97LL+eeSGarqLCqVjP9Jb3b14sGGzqAx+5HqX+1crzS/+LFfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=corHY4fZ;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C591606A320
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 01:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C591606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=corHY4fZ
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a3c08d6928so625744c88.0
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 17:45:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796780747; x=1797385547; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P9WlMbDeMYyqM1VW8EmA+Kqb1OssxwuZ1i5ImcNvzCs=;
        b=corHY4fZYGItmwkHMbfEberjqQTVId46ZEsaOJv+bq/e7G4H52PSoVHcfuctk9/lJo
         CoVN34+8j/Mg4OJpE2e/UlIfpomjXN9nYwcj3t1XCNcsTr4HNgjPimT1BdIBaeimmSh7
         yuBuDscswyggXfOewSnyzNzkvF62kZdijjBr3FmJeZffD4dye3sCtQgXWaIEFyrn8CS1
         UNZ33GyhgZQzO25lKPYkxPVsHUGv/7tWLjLlI2u5tbONhpHeXLaVhjgZmbji1+IaW6HW
         O9J1aR2MeBFjUlIUJ4+wDb499kIda872Xe2cmJqMHYXFq42Rh/dd2AEIItPxf4DpoObw
         oZLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796780747; x=1797385547;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P9WlMbDeMYyqM1VW8EmA+Kqb1OssxwuZ1i5ImcNvzCs=;
        b=KQJAeqJ3aWBizlK53Zkz0gT5lWmbZc0Zwc72rfXi002kVIiWwX0p6a696fzXYOokhC
         ZHRkeyWg1SUzfUVUcHdN0q2I2l9abbMit0tddvCpAWtHKmDS4uGmKruPLWa1VP0RzY6u
         KVHZ4vqliHmFL44WrORUo8P91r7xkVFYzhVMUARNkJeCtyH0Juhu4ALoPrsP3pNohhkq
         ZbmJQv3FhXBRifjpifIcwliia/2hmbO7yTyEYmeRUjS49w5aMYg0AxWh3LCJU8Mqs8bp
         6bhgxdcTBMZ691xVWA9QFN+ZAvY7ZFsilWoEoagHF7TLgVRtrsyItjEC2LxHVwl+9Nya
         wUSQ==
X-Gm-Message-State: APuU4Z+gVWrTng5GJapedRXqosJPgZ7zQBgqBvHSOnUVJ4g0SuRo2cvi
	Xzoa4G4Fb4vlJeiwsyqdriQ+DcCC2r3zBWbK4EK0ZaGupdwbE6Q4Pad9eE14gg==
X-Gm-Gg: AZFdTZcL/WC6y6jKj7vWBA6FzuUxqTUABl3HT1jc4tSUcjXVSya5UrbYu3i6LAYmRja
	fJG+NDng2atp0RzvsN5S7O9r88rdJaQTaPPs+6wFH2xMacG9PQEZC/uhgLoK+OpG5rq1VfHeee5
	roHxMc2qGhLMN7axlwIR7eaBtaM6qIgV62WPIAywljG4kttQ4lT1WSZ0CP4TK1Mm6Y9IPsnb9Oh
	bwPFc0GJf0pet4YmkgYoaUJ/ltsWE0cxrIcd0WKEEo20+AL2RZnU4/0LtmmRNKsIBE35ObOU2F6
	uriEicI2btf9fh2rKnytBMnxioAtmhdc5zhkvKY6+r5oJOF/4K+/nd0WQrt20tSp4bKNL2CdbsJ
	NZDYI+ywj+SUZeQmm/IkDJ2ge0BRBg3+yWMsKNti97nOsOFqGKjwMkSwccdYrPA/fcOZbomKZNB
	Dmx9OSDa8k4KvyF2hH5S532Xbg08jXBPswK0uGtTJqQEF1nFdMkPqw2GA2NOElIKvSjQ+3kMurb
	qCGiLhcZNt/fOU5Y+GeQ/ofj/XMBvlFfmB7RJ/cU4bdp3fbD02AWoIQbf8qPzcs0LQ+fdCGqstj
	7y95RsF4AiHb3ByIsxnNs4Y=
X-Received: by 2002:a05:701a:cc88:10b0:1b5:22fb:848d with SMTP id a92af1059eb24-1b5fe82b7abmr814074c88.16.1796780746786;
        Tue, 08 Dec 2026 17:45:46 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm3338429c88.10.2026.12.08.17.45.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:45:46 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-usb@vger.kernel.org
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Huang Wei <huangwei@kylinos.cn>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 0/1] usb: typec: ucsi: acpi: fix use-after-free on remove
Date: Tue,  8 Dec 2026 22:45:41 -0300
Message-ID: <20261209014542.1358377-1-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ucsi_acpi_remove() frees the UCSI instance before the ACPI notify
handler is gone, so a late notify uses freed memory. Removing the
handler first does not work: ucsi_unregister() waits for command
completions that only the handler signals.

quiescing is the gate, and it has to live in the ACPI driver.
ucsi_unregister() waits in cancel_delayed_work_sync() for ucsi_init(),
and ucsi_init() assigns ucsi->ntfy before that wait returns. Clearing
UCSI_ENABLE_NTFY_CONNECTOR_CHANGE does not stick. The core never
writes quiescing, so a late notify still sees it.

remove() sets the flag under notify_lock, drops the lock, then calls
ucsi_unregister(). The handler stays installed: command completions
still run, and the connector number is stripped so
ucsi_connector_change() is not reached. The handler is removed after
unregister, which flushes kacpi_notify_wq, and the instance is
destroyed last. The lock only publishes the store to a handler that
has already entered. It cannot be held across ucsi_unregister(),
because that wait is completed by the handler.

Changes in v4:
  - Gate on quiescing. ucsi_init() restores ucsi->ntfy (v3).
  - Do not write ucsi->ntfy from the ACPI driver.

v3: https://lore.kernel.org/linux-usb/20261208233109.1134380-1-ivanrwcm25@gmail.com/
v2: https://lore.kernel.org/linux-usb/20260903232121.271776-1-ivanrwcm25@gmail.com/

Iván Ezequiel Rodriguez (1):
  usb: typec: ucsi: acpi: fix use-after-free on remove

 drivers/usb/typec/ucsi/ucsi_acpi.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

-- 
2.43.0
