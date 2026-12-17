Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487008;
	b=e2jjzKF5PzZEpgEKJb+ZCBfsn6BTOV5AtSzrHzzkmZHe1xeQlaVEBl7YA4fkm44YCsW0
	 SdJWsG2DX6W7ocnbLrHjrT2OZDbX355ah5HIVjuHpellAS+068j+zzJZ9TjW3kMJyp0Hg
	 vPpaMEcT7P3dKrCQnhwle0Pb3b2zcuBPyn12St6YhTX5GUcsgksgG6xMEaoUQUfOaASeQ
	 PLtvv1vppmV+tn5QjD3euGGzcsZ5HRNLS3LmBJMcGR5R099Qxjc/JxNboCFj9r+Pp8MoA
	 yK0KNouzrYJVLpY9qjtEHi3VeVhqtZgl+emEZo5zPkiwQRblF4kxWBPwuljgbJsrG5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=jug6qN5fj3WTssnikXnyT1d0TeSYkxFwiSxkC6WSVIg=;
	b=LimTJ057g0AAhcIHZtxuoOWYVYBBvF78n8CL8gpYN7YC4V+gHyK5aUBO/k2N0AMb+UVJ
	 JmqmhsyPUI4MrCkSekrp/JhGWSEcPm+RORFWs2PDPflLf9I3yTjeRgZ6AbD1rG7ttrutH
	 zd4wquVc0bf2yvdm2WqsA4FA6r4jSZk8IRaBcxwqtH6N/sB5ZogegDWT39mJZaI6BetRN
	 HHmwK2sdpIB1fPWcRBVrHUwvG3VLlvTwiNG701fgvkPaU2pbQKblxSz2SuCDLpMbGxE7y
	 6rZ6p8xdDv+H4M2Hj1ELiBXYPjnLp1cDsRIYYqvVz+PLwjq6UcQWtfDi+36zj2hCNKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--madhavadas.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RT2BBRye;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524A2606A324
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 05:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 524A2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--madhavadas.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RT2BBRye
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso341243c88.1
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 21:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797487007; x=1798091807; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jug6qN5fj3WTssnikXnyT1d0TeSYkxFwiSxkC6WSVIg=;
        b=RT2BBRye9cxVv1FQ0wi2+VRNgU3Nxem1Tw9J6yXin+iSPJA9Zs5KiBicGQBG3eivzF
         lRvuxLwQoaK7Tba7vd2Yxc5TLVLFJ6wlFO5UUP749DEKZl9q1vhy2CyfKS45R0DoCZ7z
         SU2FP8YENIA4eqhpx+mPBDZKAjSHgc1H83Ha7GC07sQZz7uk+TVdG+l6cqhI1GO86jaV
         xCOqiMKghM9CeeQquX/yvtR7+kE6+8spuotZkfxCJF28SnoaEH7XI8aMpUuZs+Ive1Q4
         loSnBizMlfAF9hmwRdmN6WP4BrhLx2iC/cBbMLSw7MPzyYTdYlpqRIEY6KXcn2gUqop5
         QKUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487007; x=1798091807;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jug6qN5fj3WTssnikXnyT1d0TeSYkxFwiSxkC6WSVIg=;
        b=cVKYCsUFjl4HYcT2Se6ACt8uIFhN/6gl/v2ou1AF2Z6Lzr9ZGZZJMMEIfVhnRwFo7u
         wrJSKlYq0y1FVkBXZw8NduUAXjw52/7N3Ku1YnY3QDLwx/V+S/3CxI4f8+uOMIU7sQQy
         tfreUBPwq6C9Dlhw46q9xTv+5xBLdGQLw0l0bZ2Pt7ZQgJmEM6SiftaGTIeFldjGwGrI
         oJv/EheMOqJ4q6yBE6tXf+Dzx1vC8NxYTsGeZrC6AIL0iR9QgItsBm3BH7A+kFTTx33J
         c6G9QRiPfnU4v+dz6NQjGfIReu76dZmbbHZLz/0OvvF5JLNLbUwqhssnpbAt/pezXaNv
         oETQ==
X-Gm-Message-State: AB4q+uETxeOBEWRzgw3gx58fLlKFblRUtOWdA0PK1Ntt0ugoiZKQNK44
	I/a3hX3BkYdN6KXSL0bYo4Ax4DCpcpy9FOmkxHo4nhgA+odsj43hMy1ZaTsujzgUsv4JLyDgZXr
	rcutBOiDYFoP6NTxOfHfAEQ==
X-Received: from dlbsi8.prod.google.com ([2002:a05:7022:b888:b0:1b6:2b2e:6633])
 (user=madhavadas job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:6957:20b0:1b6:2426:d846 with SMTP id a92af1059eb24-1bc08327a2fmr728133c88.17.1797487006996;
 Wed, 16 Dec 2026 21:56:46 -0800 (PST)
Date: Thu, 17 Dec 2026 05:56:43 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217055646.2906771-1-madhavadas@google.com>
Subject: [PATCH 0/2] usb: typec: ucsi: Handle composite error masks and retry -ECOMM
From: Madhavadas Pottekkat <madhavadas@google.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Benson Leung <bleung@chromium.org>, Jameson Thies <jthies@google.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Prashant Malani <pmalani@chromium.org>, 
	Guenter Roeck <linux@roeck-us.net>, Madhavadas Pottekkat <madhavadas@google.com>
Content-Type: text/plain; charset="UTF-8"

This two-patch series improves UCSI error handling and transient CC
communication error recovery in drivers/usb/typec/ucsi/ucsi.c:

1. Handle GET_ERROR_STATUS Error Information as a 16-bit bitmask rather
   than a single scalar value in ucsi_read_error(), so composite error
   codes reported by a PPM (such as UCSI_ERROR_OVERCURRENT |
   UCSI_ERROR_CC_COMMUNICATION_ERR = 0x90) log each active condition,
   return the appropriate errno (-ECOMM), and log zero/unknown error
   bits at the end instead of falling through to "unknown error" and
   -EIO.
2. Retry partner polling tasks in ucsi_poll_worker() when a callback
   fails with -ECOMM, capped at UCSI_ECOMM_RETRIES (3) and paced with at
   least HZ delay to bound lock contention on persistent errors. Also
   preserve cached connector state across failed reads via temporary
   buffers in ucsi_get_connector_status(), ucsi_get_src_pdos(), and
   ucsi_check_connector_capability(), defer publishing 0 alternate modes
   until no ucsi_check_altmodes() retries remain, allow
   ucsi_register_partner_pdos() and ucsi_check_cable() to cleanly retry
   partial failures, and suppress dev_err() for -ECOMM alongside
   -ETIMEDOUT in ucsi_read_pdos() and ucsi_check_altmodes().

Testing and tooling notes:
- Verified with scripts/checkpatch.pl --strict and out-of-tree W=1
  compilation of drivers/usb/typec/ucsi/ucsi.o on x86_64 (gcc) and
  arm64 (clang/LLVM) with both CONFIG_PM=y and CONFIG_PM=n.
- Runtime verification on hardware reproducing the composite 0x90 error
  is still pending.
- Drafted with AI coding assistance (Google Gemini) for patch
  implementation, changelog drafting, and build/checkpatch verification.

Madhavadas Pottekkat (2):
  usb: typec: ucsi: Handle GET_ERROR_STATUS as a bitmask
  usb: typec: ucsi: Retry partner tasks on -ECOMM

 drivers/usb/typec/ucsi/ucsi.c | 240 +++++++++++++++++++++++-----------
 1 file changed, 161 insertions(+), 79 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.98.0.rc1.299.g237ac43ce3-goog

