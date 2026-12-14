Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247994;
	b=vZ3wWWHUxT4XyWGlBGPs0fDvp3/2MEUDi13qgab0ZTlDJnTRtgrr+xcZACF8HSzDXlVq
	 p64xokn1SAvidmWCoUIir0uaSwH6jupO2KZfHoh2UUjo/PGsD9rhtMqeF36Sk9Da2Gvn0
	 26P7vEQVOyqWvHllppfGiSDTU/QRICA6/2Y2DxNDXvsm6U+TTk7DKfCsdtTJ5W7dzp70D
	 a51FWnwzg42OporBmPQgB1qmXQOO9F6XR8uNcO9SCJT+v5pir4lZiktxq81OiO5ULXOkd
	 KD9lVETK+lBosw0nHMJP7Zll/MHxG+tdkxhI3B4aCyYqFldvCS+i5dwwysf9U1tdS3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=VcXuVXNcXzc+GPpguw9tjET/IYV684a1VQyzxeCdiUM=;
	b=Ylb4+XrzS5bGRFhYMMJm4eNBGn+bO36CYaw4P9TMsQ0/aqD3MkQhuubuZHc8hKsVgvvy
	 DTDqw6z75MVOnYzFyFSy0daCSrM7aO6t5ZnPVDLNULn1Cjx6CbI6pmDUIB15D/cUImYUT
	 QBuPuNF31V9TKih4vzu4IE74QAxyLYLUw1V83iU5uUVsEjZI8pPRQ2bMK56iXPqFvw1Kn
	 fXvXU8rDztbeW9H78+vTLjVfSPnLfIeJdovdgPQYd47mGvBUozQLJYJRaDpWjkcBcSCDf
	 xIm+9bao+l7Ft2tmvZka4uQQqjNi36+RbPeQiDozuLg05KA/IR8P7dTmsMvTaJxNU1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=uHU0843C;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A2B606A69F
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 11:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A2B606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=uHU0843C
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so1632704f8f.2
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 03:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797247991; x=1797852791; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VcXuVXNcXzc+GPpguw9tjET/IYV684a1VQyzxeCdiUM=;
        b=uHU0843CAr8jO/bmAkYjrfXtMLhbSg64+1zqwODF+qVViSZAgGr4eYqWNYGTAQd3Be
         97VxWvI+IsFLbIDAWTvZAK5cbgewXAfdPXUpaEqyjTsbGIQs7fGwk3FOJtVI/0pLFpP1
         xFHu/i7awi76QA8J9vC+nF2WXP2WMSv7FqgHJkDL9O3XyhAVr3pw/Ex7TF4p86iseMIM
         yiCZd7wl3H9+WGZNQbdANXRB76/bOgWPiFGyCwZqy6NWAHMwuegZPZ4vaM68yaR2ohF5
         4tdEDXMx9UTeUv8dDEbvRgfEJw9jkwf0TT5La2mEXV0csgkQNDB/jeJy6eJnpM5lInlc
         HyoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247991; x=1797852791;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VcXuVXNcXzc+GPpguw9tjET/IYV684a1VQyzxeCdiUM=;
        b=OzKt0Y70Du9RcbArwV+cKX8uvobAPlWuHPvmrFqfPSy7jD36eijRYsdRN5s2iW3wCN
         wc/fj/RLAhX/Du8mgvSSdT49Wd7UHIZdiy6pG+2B+PdwnBsxK8NivsWP7mwJsrK0H/7E
         YrnN2tN/A+NS26KLmyGjTrMENs2SFw9AkUtSf1v5xmivfgpYG1xJ98Sl0XBGtqsRfKxJ
         td2D/u3+JSRvDyWvvb82JUHsfrmC10ERUMEa2aQUd9AxcFDNmqRUcn/gtgITw0iiNBEb
         aeA5q+hVuazauxopNWrS7xxvZPCR+rtiFsUnbA2o+zh2Vi96C9ecW2/ZjtTftd438tOe
         2BtQ==
X-Gm-Message-State: AB4q+uGWtKa9Tn7KQxI+LyObaOLOQQAKipImCvx+yXRyXXic/LPqErLz
	4EFz0m31R+MLnpVztgf5lXJoEZvFlEWujyEvJnqG2hxchE21pWzzaSPZH8eK0LQedKw=
X-Gm-Gg: AZFdTZfLoXOpCkjXDXHbJwoBWvV/6MtuMnriUOEyiGEKumlx1X0DkUHQOhwBpqSRnJZ
	kVdWzXyKb0K3o9WXjpN0mRty44o7KumOV4hUGKrPXSe4eD0Ajw0scgE67z6arapq/uriDGc6A5y
	wU9Umq5mxnr+hEb1kBqq+h73u93C6+g/IV/CMu76EJU3NtZ+oEsVHpeD5RfofG9ad70qU3sR80F
	RY4lSV8aLy56dHjvZqgo0J549UUy0Y6dUVdA4KD8KwMUV3vTAD0uDRJsD/lllMR23hHuVJAA8CR
	tUEclOBZHeDCqHQANKWfCS0OCDQ1bBaTn0oDob5yZWXexcWFQMJ8nxei6dJCCSVRQpeLwSS4RP1
	HwmlCLlrdrEH0Lwm2GWOqQmEdMhFsdJXMnNBZI/uSOj5zP/Ms3hiG33jEciH4gudFWt27UyNaWa
	5O3D6Gc0NP8P1BPkvwztgK8BJDtHXohKG83UERbrzher1tDLzgB87uaK/2pqCger+SBrfbi3wRr
	IS5ayt/e/AhEEJWP+Mbv8CkqbmclhEPq0JhXrsEyiChuA4eVnwRgaoHvvJqB202uHaAGqGQLvAB
	oZCJlSGGbbj/60tTRE9s9+S7D12oCYkoKst2J04Icd4punnA0e1UDbEkhz80ih9RsiLYsw+RBVI
	5JJ1QgzLooioAYH34onaAJFf/Xn0O0yY=
X-Received: by 2002:a05:6000:601:b0:4c1:62a7:175d with SMTP id ffacd0b85a97d-4e4e7eb378bmr10706284f8f.40.1797247990417;
        Mon, 14 Dec 2026 03:33:10 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209221sm8832981f8f.13.2026.12.14.03.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:33:10 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Subject: [PATCH 0/2] usb: typec: hd3ss3220: Fix lost attach and detach
 events
Date: Mon, 14 Dec 2026 15:33:01 +0400
Message-Id: <20261214-hd3ss3220-irq-v1-0-47cf854dcb42@flipper.net>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMPQ6DMAxA4asgz0RKnJYiroIYSOKCO/ATA0JCu
 XtTOn7DexcIRSaBprgg0sHC85RhygL82E8DKQ7ZgBorg+ahxmBFLKJWHFelrXb+6egVaoTcLJH
 efN6/tvtbdvchv/0mkNIX1AMW2HEAAAA=
X-Change-ID: 20261214-hd3ss3220-irq-030bc5be7d82
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Biju Das <biju.das@bp.renesas.com>
Cc: linux-usb@vger.kernel.org, Alexey Charkov <alchark@flipper.net>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2093; i=alchark@flipper.net;
 h=from:subject:message-id; bh=OjtApBT/5vMav6f41Y6SXrAg/DUcac2+zU3Hj7wAzKw=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTLX/4+78ftU9UHN5QdU7IV9740s+5CzpaFPSH+q6q8S
 3807FiR2DGRhUGMi8FSTJFl7rcltlON+Gbt8vD4CjOHlQlkiLRIAwMQsDDw5SbmlRrpGOmZahvq
 GRrpGOsYMXBxCsBUr3ZhZJiULuhfkuz5efLvrpvB2c1lOwq1FnzlfJR55Fr7KymN7DCG/8Wm8zP
 cz4v7rjmxxMGvjc9KMcLL4eWGxaZX9znvcFTaww8A
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The HD3SS3220 holds INT_N low from a register change until software
clears INTERRUPT_STATUS. The driver requests a falling edge instead, and
clears the status only after reading the attached state, so it loses
changes that come in quick succession. On a Flipper One, where the
interrupt goes through a PCAL6416A expander, the port then either stops
reporting attach and detach until another interrupt on the expander makes
it read its inputs again, or keeps VBUS on with nothing attached until
the next change.

Patch 1 takes the trigger type from firmware: the device trees that wire
up the interrupt describe it as level-low, apart from one that asks for a
falling edge and keeps it. Patch 2 clears the status before reading the
state.

Tested on top of v7.4-rc6 with another Flipper One switching the Rd of
its FUSB302 on and off at random intervals (80-260ms on, 30-120ms off)
at the HD3SS3220 port, while the HD3SS3220's status register and VBUS
regulator were polled every 5ms:
- With a falling edge, INT_N stayed low 9 times in 2800 attach and
  detach cycles; with the level trigger, never in 6800.
- Without patch 2, VBUS stayed on with nothing attached 11 times in
  2000 cycles; with it, never.

The level trigger ran with a later revision of the pca953x level-triggered
interrupt fixes [1] applied. Without them, INT_N stayed low once in 3100
cycles, as the pca953x driver does not re-read a level that is still
active once its handler has run.

[1] https://lore.kernel.org/r/20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
Alexey Charkov (2):
      usb: typec: hd3ss3220: Use the interrupt trigger from firmware
      usb: typec: hd3ss3220: Clear the interrupt status before reading the state

 drivers/usb/typec/hd3ss3220.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-hd3ss3220-irq-030bc5be7d82

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

