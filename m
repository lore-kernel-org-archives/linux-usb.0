Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000383;
	b=nZr6W2X6HUL5vlBs50W8sRQ0Nf4UobKG4uA+MiT4IzKbUkqh7wQxnOjJHHyTuzhZyQhT
	 DDijXDz/kxOE9K4UeRLzhBvyD75anjzCG7BNZ/J58w9IMRPyWjQSMTZy/iHtCF61xT36s
	 nfrWEFNTm8Zfsh07TSOXPNx2rImWsMbEM4cmqpO0yITYF/G0ne8IO5sH1q4EZ8jI8cShO
	 c/UFrZetwU9y64ejQxSoz32KF3VVqU2LgIH0cSkF3hPMh00P05I83JqxAnGSr5lpq84U4
	 vvt9NYcVam1w2XKyCW1JL7XK5SML/rtMz48Y89y9RqEyheAOQUVhmrNSXVP9PibBJGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=OadHzzvIh088Yr7lcTbykSliwFc6uNp9cGYnlOSSVco=;
	b=3JDB415brwpIhItfUhs3f6gT+nbxEYZR2YSRywAGVoDsw+2OUH4MF6eaGO7NOe9w/imy
	 Ekrazo/5YGrj7nIChWYivVJsrKYNDuI0IFbDDNKuxR0pEHDPm4hinBWudwcvrl0LWMfTK
	 YV9ZgOx6y1kaByIT3Y4gxrlnJ4twrXjyVITDeKWGnnhBmhy1EqiKQuDAQR54lG35P2qpw
	 f1gZ5z1TNbecq1G0tUvSeaxDYzaelA0vptjYjIjuVQbIu8sCIkK2oYmHDleYqhbCUwZHQ
	 2vpGVe3OYSZLeaVTeIFPrphsqjgTjK6fXnG4eTMmuDplVSOt6TVX2oH4LURN2iztokQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=dev.si;
	spf=pass smtp.mailfrom=dev.si;
	dkim=pass header.d=dev-si.20260707.gappssmtp.com header.i=@dev-si.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Qe9jrs0S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC670606A329
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 14:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC670606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dev.si
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.si
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dev-si.20260707.gappssmtp.com header.i=@dev-si.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Qe9jrs0S
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso4945715ad.0
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 06:46:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797000381; cv=none;
        d=google.com; s=arc-20260327;
        b=RYjcV9uTusrgvnwkJNK+4oZpuUl+rNtVAH+cM9TqjgvEpDc+/B0anaRq896yiYQc6Q
         qAf4Tz0V1AdRpoh215TA9/58Gz2YWT1eKXmG5X8SB1gZAh/2EL8llqCHa9JANzY81McF
         WnQsSC00N1Tk+VSN5yRPmxECA7r+aDeZ56wRnDpF6jyMBbPxMoUoN2bElhdGePj6kLhw
         ziJdt2SHiFhqUI552teJyoynOdsUq8DId5ITBQb1MmTjGsF3xQ6h5Z+Bhmnsc8xcIjKe
         FrAswh/elVlzIOjiIDnzrnyPE3/agaHBqAPnlVmxrhflyrWFYtZrTfbumlsQMisYUdze
         EAPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=OadHzzvIh088Yr7lcTbykSliwFc6uNp9cGYnlOSSVco=;
        fh=eEYadGRu58FfuEq1P9eGDTvRdfe0QGEN+mDCKdzSQ70=;
        b=mj1c7y0aHsnEFGAHkb5eQ3oTMmAcI1jagYr7n6hHHHzUwG/TaRzKuD8dLicG0iYu10
         BkN7iydPClVN9Nz/NrlkxIeHigYCZAIxbFaqelJ4OfyAW0CHO1q2H+72WAsl0Hl3m+Y4
         eESwyXsletKepoovNnS1M4HM5Cg6oRnVIKOh9l+WmqrGVPqLkVtxdtbqCKgG3kmF435P
         vv6lqFx/+/cnrUcekt9PTnIDhAqKX5//g1KeRBM5TJ76UGYaG8zG7wULut12ADJYNeoS
         2lzOI4mtEN4GwK5fdGHIvNzT1e8o74oi9jIyS8Zbj0ESoKxheDKslHuC8t5xcMCyUL5D
         531g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dev-si.20260707.gappssmtp.com; s=20260707; t=1797000381; x=1797605181; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OadHzzvIh088Yr7lcTbykSliwFc6uNp9cGYnlOSSVco=;
        b=Qe9jrs0SdWXH3ZKiAPwBiuR2bc0vsS/J9/r1VEfsHOdWZiJffdvRr2rJQlPqeV3rb/
         2NbCCviv/e6oRU17EUXZtcrejEWy+Lhf4iiJWfEvf62MxWgMgeZPrTn7C3WDetpINq3v
         3Y4IC6tCc6oY4J42nelHVQWrEVdsG/n5jnDCaEZ8eBtSuVZs+xtzU2SMdLeA6ChrPNnq
         HeKF+ApabNw87+vVu+79xni9UZI1VKy375zesxnaPqYa4qNvzdOo42BVVkSmpJK0DZPo
         E7/GcaqLB04cqNXOpBiZayEUrVwID+YHUzA0MQNZTJqPCzWAIHYlGcWKzpCG62wh/iC8
         1sew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000381; x=1797605181;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OadHzzvIh088Yr7lcTbykSliwFc6uNp9cGYnlOSSVco=;
        b=po5RkXiT6qCUoUVG8PTdqRCXi9sNu/hOxCMhzdhd08yF+jjOV0IMoI4vsaNWg2WSXO
         VxfNt4nPXH8mGDr8rFEkXt6lYzPYzBZgpk0TxBMNS9kQbDLCAm2ZH9hb5zcgXzDIW0eE
         zHTRiRJxjO1KhSNe1+nqUYBqHFzH9hVBPuyw/WQ+6L8ay8d3w9Rm3S2OEmlw/qRYMJAL
         jfLrYmSdAxNJ3gbgWAaBIGdZrl0q0TyIJoJtmKBHzakdDAXQ+FukDXg9WTj+pZigsLqR
         bQGjWnI3ZrnCHt1KTjCo2rCoKBhqb7v89zmF/85pV11Hd7/lsRvtjQTdzNTZGbA4zv57
         pqWg==
X-Gm-Message-State: AB4q+uG0qPmLg8xLmEOspG2qLRvfRw+pxVNIyMikfu3gED5krrhAcnK1
	1wV3eTtAQ7ZFMIw/roqhNJ5zORf0Jk022X7I20mSYczBMUpaaoGJjFx6KECw/dit4/eiBQvun+R
	utBoMsRr7x1VKAVPaW+KVkm4Jj5ipvsoU52e2t4bq
X-Gm-Gg: AZFdTZcWl2MP4di+SxzCcHpv/9RcLS/zTPh1cSh5T+6gx81jmqJ4+MgDJfyKGQB646k
	jjcRLLwzvuww7nFuOmcgVE+J+9l6vTFXYhPGvD//xJRXZ+6kPlULNQTdr9XGzQDsetBBNgimKg4
	4kBN3L9qshiYGqtSuxemGrfLE/sF9skLA6EILKLkwVhZia33HU1afIhYrgYUxYVhmowNeEznTzV
	zR5u50VANeXumBYOtRJoo/8W31yIV+3HwIyjuX6yTqWIGmqKxsEhJfmIo6VXszgLFgHHno/GxJX
	cC33i11hzzafz4hJA4uioP1TehQPTkdTR7DyM+JclkDyJ3WTuXUE7hXLMSPrdTsCyMSUnyoocgk
	/52+UmOUTps1hL4I9CSX67eqllaeFMlm/8V/VkOGH07en1jIgBauz6kjfWQ==
X-Received: by 2002:a17:903:1987:b0:2f1:19e3:f972 with SMTP id
 d9443c01a7336-2f4860f25f8mr12966205ad.39.1797000380829; Fri, 11 Dec 2026
 06:46:20 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 06:46:19 -0800
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: domen@dev.si
Date: Fri, 11 Dec 2026 06:46:19 -0800
X-Gm-Features: Aa3M54oD5EsTwF5JF8wkavoqmvj2G2GrTI0tMBS5uGgG2Lit23OjNRaC3a7fz3c
Message-ID: <CAMvcdZRwPpfwX7YY7cs1eraZMghirkn0Yw8+f4PW8r_UNSi3dA@mail.gmail.com>
Subject: [BUG] usb: typec: ucsi: Lenovo Yoga Slim 7 14APU8 rejects SET_PDR
 with bit 25 set
To: heikki.krogerus@linux.intel.com
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	mpearson-lenovo@squebb.ca
Content-Type: text/plain; charset="UTF-8"

Hi,

On my Lenovo Yoga Slim 7 14APU8 (type 83AA, BIOS M6CN44WW),
connecting a Samsung M7 S32BM702 over USB-C sometimes gives me
working video while the battery continues to discharge. In that
state, the laptop reports itself as the power source. Reconnecting
sometimes restores charging.

Writing "sink" to /sys/class/typec/port0/power_role fails with
EINVAL. On the same failed connection, I sent two SET_PDR commands
for UCSI connector 1 through debugfs:

  0x0301000b  Request sink and accept incoming power-role swaps.
             Rejected with EINVAL. The laptop stayed in source mode.

  0x0101000b  Request sink with bit 25 cleared.
             Accepted. ADP0 went online and BAT0 began charging
             while the display stayed connected.

The rejected command logged:
  ucsi_acpi USBC000:00: possible UCSI driver bug 4

Connector 1 reported GET_CONNECTOR_CAPABILITY=0x33e1. The raw
commands were written to /sys/kernel/debug/usb/ucsi/USBC000:00/command.
Bit 25 is the only difference between the two commands.

The capture is from NixOS with Linux 7.2.11 and a local ucsi_acpi
patch that assumes UCSI 1.2 on this model when firmware returns
VERSION=0. Without that patch the driver probe failed with ENODEV.
I also reproduced the original no-charge symptom on a reconnect
while ucsi_acpi was unbound. The cause of the initial power-role
selection is still open.

Would a model-specific fallback for the rejected SET_PDR command
be appropriate? I can provide the local patch and the full trace
if useful.

I used OpenAI Codex to assist with the diagnostics and this draft.

Thanks,
Domen
