Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164218;
	b=DXDrvR/t/+U+nh0nWEi045Re0F5/zmIXkT8JZ+Z78urJvJblH+A7kU+QULMPZWHNKZ0r
	 JEj2cDghzKP3lP5vOfO7Xr51cgJgRQ1k1jiHxNvG2qb13NmEQPGEVLMT9G7Oe2HCr9HAo
	 NU8LVRGGFKpkk8SK2kYDoI61pqiL3naADlTKbkO/kkNZuLXpgtr5732KOg6HP6rn9puFe
	 7wLByY+dJtDasdi/OUHN7b5v6/YtRMIdFWI0g2kgK++eB4dq7Ul5X7imCB1U18VL8HziR
	 THFxe/epKuNGQ219FU1yB5jC0Ub0mClObAZGYhAvmtTRZGct+34kA5Ft+bC3L53EL0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KM4S5ZPSjIk8GIUcHiexgCecPnQKnhcys/jOqOvhj3M=;
	b=unfBQ48Rdw9HXRVZXT3QDEI2pfUYiDAoazdVALTQOHJ0cECCZ+frA1t4i+jqTkNI1gnp
	 EWRo7ykq1LCXmo7vSTI1drHuqin5WZRgEqFL0ie153PeSVu+187a4cU6hkJFXpoerNF1s
	 f3ifzAxCWtSQaVDrlGRN2V0cfj3niDtFNxeP330DO+CHkP35FMrLkVNbyjdGQRlB//zvr
	 cA7t4T0NhbkkgBAlFaRBQjqp6ltUqudev1JvHC1VEo/stXtynQcyFStaZUgA45doRKYk6
	 i/ijDrqQWoo9y/HMh7vHisyoCXy9orkPq1SbKA7ji1c+R0rkOJGS+81fJBQsBKIf1ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JmGHVZls;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172F4606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 12:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 172F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JmGHVZls
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so5650713eec.0
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 04:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797164217; x=1797769017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KM4S5ZPSjIk8GIUcHiexgCecPnQKnhcys/jOqOvhj3M=;
        b=JmGHVZlsZegMlkuro0/cnAyZBL6Ur/E1//yCTws0E2E99NAql8eGGTTYEmhNorC1Cx
         jhKs+hP6pUW4o/DUhAr9QXfAV0gKwM6CX2qnYzHg4AfXP2n1hzkm01cFlWphRFS3tiL6
         cdLjG5GwjkMTw+fSBiQMp22mG95QzXLJXE0/uNjaLrCG5OkqImfDdAdVfvzZoolgpZGB
         g1Be0gEykiL0dnBgjw8w/ZAj2pBoLv/C+yketdgywm6KKa1/xuKDAB9sk9amqBsNgDaZ
         vvx4byzmaLmS6L4COhbWk7i8e/ZKmZgaO1+A7EbFh9t60fjRPlbFDHU+tHmm6grZxW0r
         kQnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797164217; x=1797769017;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KM4S5ZPSjIk8GIUcHiexgCecPnQKnhcys/jOqOvhj3M=;
        b=ynCCOuHUxmQ5mzXzIovJSjymqFGh83Ur/CHMxu4nREhRyGIJp1f5q+8WVQIxoYTujM
         s08no6WJH/OPvq9Oeonn4dhsrldwgn0acTsyPl9VTAdvmPwKvDuobvvEwmpscOPe5OX7
         vXuS/9Ewun09v/1SK5YYlkuOTr/bj/T32uoCvQcrOgJdtU6tfCBJ3FPDeOEwabQ82jqK
         x/NdCyG7dlvfrQtPsaw/rttahp0olQA3n+G3s54UloFXG/BGFCSij0sBjFx000SVUByh
         wex61gNX6lp6CycFbzOmkFLRBCx4e5MubaGr3eYD7GwLnlM+JI9Turpov04k+naV2Wyg
         jnRA==
X-Gm-Message-State: AB4q+uHYzLRVhA3Kc+S1Cznjk9VgKvdIJ9JayKlGc/PpDxT6y1HkqHVw
	SIorI5jrr7i1e60nHy7T08xHYm+iViLJ988ax6P+hgqN2E5TWxq/hY4g
X-Gm-Gg: AZFdTZc9AA6raf1wB4hlEJu7RYFRLC1YQjfd/y9v2SPTH7WT23obovywE1QD/k/b/ap
	AUZnOorW6t7enEdpuEHkzUWX7ugzobhReenKJ6Wq6Edhl72wA7vMZFsbzMF5ZsP2yzoSH2NItCP
	z0Hlhj6sxAIFMQbrWckFN3JusOPaDrsizKeBqrfKAVrTin9UsLUDwnwFndQzKbkZGrvOCWaLZhu
	GgT4dtFLGiPmpiYwCH41Xu7AJPi42+v8ksS3Jpjnq7sNSqsiX8T8bQ9Lm2Jrpid5UWFh1QQ0u8k
	5GaKPJGoF/2oVKI4qjlzPgZW+kEvGEOPj1i5L5FnCdCTcQl9ef0HNFiIPvSq5/8JOjROl2F2MJk
	xKCC+KO5XF12UbXQ4knITI7MS8HVs/QyaZVfwsp/x971J49U1ZXqTH3IOV1Mmn0qvQPBdW2sZvi
	9asFtahuZ9Vj1Xhie5bhrQtica1OGrf0nsY64nOviC+S885WBwRotEC6UHN4mGpXuT9p7718N0e
	pZOsXsXszj6loea+S4t8XTHQkmwZrX1D6smFNY56qxyvJwdbbAmck+hRx0EGmL6wf/htPNGVxI7
	v8E2Myj3+aT/SD9llIwElWgJ5fSSTA3LHWKfiACh0Qo=
X-Received: by 2002:a05:7300:2391:b0:36a:12c1:3adb with SMTP id 5a478bee46e88-389fc941b0cmr4851768eec.20.1797164217116;
        Sun, 13 Dec 2026 04:16:57 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6a2sm17299630eec.9.2026.12.13.04.16.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:16:56 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	hansg@kernel.org,
	sakari.ailus@linux.intel.com,
	antti.laakso@linux.intel.com,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH v2 0/2] usb: misc: usbio: check control IN replies properly
Date: Sun, 13 Dec 2026 12:16:27 +0000
Message-ID: <20261213121629.415179-1-vineet789thakran@gmail.com>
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
Content-Transfer-Encoding: 8bit

usbio_ctrl_msg() does not fully check the reply to a control IN
transfer. Patch 1 makes a failed transfer return its error code; a
signed/unsigned comparison let negative error codes pass the header
length check. Patch 2 rejects a reply that claims more payload than the
device sent. Patch 2 relies on patch 1 to ensure that ret holds at
least the header length.

Changes in v2:
- New patch 1: cast sizeof() to int in the header length check, so a
  negative error code from usb_control_msg() is returned instead of
  passing the check and defeating the new check in patch 2 (sashiko).
- Patch 2 is unchanged.

v1: https://lore.kernel.org/r/20261213105427.240866-1-vineet789thakran@gmail.com

Vineet Thakran (2):
  usb: misc: usbio: return the error of a failed control IN transfer
  usb: misc: usbio: check the control reply length against the received
    data

 drivers/usb/misc/usbio.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

