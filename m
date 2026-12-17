Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533883;
	b=LSQ4VP9aN8Eqq1W/8UnMWS5/lwEmrTJkXmG51U9Opp+l98Ai0es8xMFI0YFzMsZtGxng
	 o42NbZMpXdjw0f5T0Nm4AO9xQTvZczh0U5hm9lIFBj1IaqhcuBzwnxAY6i4AY1yCZRR6T
	 go2mMtPbYNduh3nq/AmmmQhWjTEgSJfUG6ZXzhhf1EhsE1KS+PhKOLIyUAtzQPe9fNWcH
	 YcevoDm34ppWkPgYgLBFT42zqwskaPfmLItr16a3xIEG5n2Qs8ciFjJC1Kd07HlwmSYQ6
	 w9g/nxNLLV/1bzXV7TmnDP+PZHIQJUJXrK6TwmoT0kDvGJinD6MwrwCJUCMoa44s6LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=v7VWMQkhBIueDeQNuG3u28wbpc9KPm6fcNYf8kUO2WU=;
	b=jhs1RJy+AU+3ysP2+XS6XKOWIJLlusUN75hfDDJIczJvcPLGVsLYaXX01acJavQjJZyz
	 EtYUfTB7Vg+MvfJ9isAV/7GvD3EfolnP4/FsjjLedETxLaweSMSRWvOE/1Dg63HX9qo3O
	 qFZQoOoUv+3p9g1iRZsdEIKRRYKWg4kEo37cTGWlV9HeZ/+qAfAOFPnpiLcIDUARovw8q
	 F5a6OTIAPaQbmXe0uC98ODFnYCuSma32a77LsBKYFkf0fPZswku7jQ2PH7MxOARXvvGRi
	 FlL6jGEWs6Hlmt6Or9rlzWTlQvUJwPbuWqkMPOHQacLT2xTlYp9xGowJlpWxx+4LWXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--madhavadas.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h165REYq;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA6B606A329
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 18:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DA6B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--madhavadas.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h165REYq
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f32050e72so293462485a.1
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 10:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797533882; x=1798138682; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v7VWMQkhBIueDeQNuG3u28wbpc9KPm6fcNYf8kUO2WU=;
        b=h165REYqAbZtWFn1Ae1D9MRfnE2dmJzXLe4cu/1YgnAQNAYmKhqUfTpfmAIuJPmr47
         IRPRZl/mGKTMc7SHo8fBRwFZHmAzNjPQzC2R3MQR+A8xlbqsqKQ9f5zC8V/Emga4E/Wj
         ueB7JDeCp06an2dc788Kcxccm05b6Susc1Bsc3rzkdkvxuHyZghNgcrUi9ONZh846Enr
         +XB8WtTQ+Wp5tQWef3dAwSeuLxtmMMd11tZOeOExj0cycPb0PICMQFilBz3KvRMOovzH
         K29ZEgxeySKkWiGiMqMR2H5y2wFnvrEc/gLoQ2saJUYygolXKSGdLmOnmJGz83aDZZNX
         MlIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533882; x=1798138682;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v7VWMQkhBIueDeQNuG3u28wbpc9KPm6fcNYf8kUO2WU=;
        b=SNeEtxigLhwbSix6tuil7xciHcwGkB6oGoYJYhr6ArRKqW07HqsjvLbjxa68coONjl
         vAG5rZg4mPPFJ2i/fD1xpHUgx+080z+XBTojwy35IfnYZsmENR8rXKiEuJU9ydUhcPdF
         wLIfojLx0svENCj3vVBK6tYVI49aNl1Nxp8hc9GMZ3gRCZuN8mdkIiHjzNu0Dq88U2Wj
         lUDPAE6IaIaN7QTFPnKZ4ijqX2826n0DWBT1QpE6umgXjazkark1ZJZmxU3Kb1zNyRyD
         /ApbAwuVjeK08xfr4T40PjDBgyYeMXGPG1KpQEo4h2a9sgJPJqqejpzpUST+tBq4MRiT
         kGrw==
X-Gm-Message-State: AB4q+uGhPUHu0yFld3cNaCmMHvyvwsKBfmG75Ifwj0L85eQ6B/Pc/cE3
	Qgj2h30wvhuAFW1WMCjlRilg4PJOgILNIRRtz28a7XqrHXvTRk8Zd+q1ut6ts4tSMaqRs20L6SO
	0TtIMqmVA0yJj9Y9+9Kq3cw==
X-Received: from qkntr14.prod.google.com ([2002:a05:620a:2d8e:b0:94c:8dca:a13f])
 (user=madhavadas job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4556:b0:93e:49eb:a274 with SMTP id af79cd13be357-94f11ff6c8emr512182085a.23.1797533880111;
 Thu, 17 Dec 2026 10:58:00 -0800 (PST)
Date: Thu, 17 Dec 2026 18:57:54 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217185756.3837321-1-madhavadas@google.com>
Subject: [PATCH v3 0/2] usb: typec: ucsi: Handle composite error masks and
 retry -ECOMM
From: Madhavadas Pottekkat <madhavadas@google.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Benson Leung <bleung@chromium.org>, Andrei Kuchynski <akuchynski@chromium.org>, 
	Madhavadas Pottekkat <madhavadas@google.com>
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
   mark queued partner_tasks stale in ucsi_unregister_partner() so stale
   retries cannot fire against a newly connected partner, preserve
   cached connector state across failed reads via temporary buffers in
   ucsi_get_connector_status(), ucsi_get_src_pdos(), and
   ucsi_check_connector_capability(), defer publishing 0 alternate modes
   until no non-stale ucsi_check_altmodes() retries remain, and suppress
   dev_err() for -ECOMM alongside -ETIMEDOUT in ucsi_read_pdos() and
   ucsi_check_altmodes().

Changes in v3:
- Patch 1: Unchanged.
- Patch 2:
  - Keep ucsi_register_partner_pdos() and ucsi_check_cable() unchanged
    to avoid single-role PDO re-queries on power events, doubled 10s
    -ETIMEDOUT stalls on passive non-eMarked cables, and SOP' plug
    altmode retry issues.
  - Mark queued con->partner_tasks stale in ucsi_unregister_partner()
    under con->lock so delayed retries from a disconnected partner are
    dropped even across rapid unplug/replug.
- Link to v2: https://lore.kernel.org/linux-usb/20261217062650.2954177-1-madhavadas@google.com/
- Link to v1: https://lore.kernel.org/linux-usb/20261217055646.2906771-1-madhavadas@google.com/

Testing and tooling notes:
- Verified with scripts/checkpatch.pl --strict and W=1 compilation of
  drivers/usb/typec/ucsi/ucsi.o.
- Drafted with AI coding assistance (Google Gemini) for patch
  implementation, changelog drafting, and build/checkpatch verification.

Madhavadas Pottekkat (2):
  usb: typec: ucsi: Handle GET_ERROR_STATUS as a bitmask
  usb: typec: ucsi: Retry partner tasks on -ECOMM

 drivers/usb/typec/ucsi/ucsi.c | 162 ++++++++++++++++++++++++----------
 1 file changed, 115 insertions(+), 47 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

