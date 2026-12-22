Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936395;
	b=JJxFg32OhMJi2yxER8yCEeHeOPZvjeIgyFv/LlXz7ACaiQmwDlaE1u3Y1dyaVBj7V2xc
	 8UJhf9e1iBVisjVw1DACExzKlnW8nlWngdp4Rdnz96P7TDPEAK9bGeCLAoAeeGpY6JuVH
	 VWo6WaAAOgPFc5OKeyuC2F1Vze7EQ7bn1HGTP5VyU5JSR3279gugJFASnWzoePj/PGPkD
	 ZSCrFee+WMx0h/mCP0s2ZnccqgV3EegV7P6T8d7qj2l8/5u1iUmAlfulJ3xlAoNldGsGw
	 7q8vbYDh+SQw0fMEW6wuVXO8YZ4Q/0TlZW5aD1nyIKjBI2DFs9HIgac2bu5OWOFamHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5DhBAjYq2Ux2hvPbV1okwmlhqCdXE4k+q3HC3Fmysi4=;
	b=DI6U3ONrsz8oe5J3wbZ3e2tx3DsV5f0RNeywTq+hh5XvRNHMxVYruUMJlG7/T4pRYGjg
	 H4mSoD2AtqJKdwUyMx7C82CimvIjSQpiCZrZo55+1JuN+Tpnj/VmA630e2zaEljlG8h5T
	 KSk9CocOQLF+TsQkRIfKfTeiKY3fhHmtUGqQiqCeblkvu/MK0midZLFO9i/T0ReLLLxsT
	 ++Cm+nkIlLE4YKGipI4IlQi9rT3qE26d8VW71WHxyWz0FjDXdFetnlK7p4+AK9w9Hkf2C
	 rGH0OiX39NCOIpue7PDRJLqBs6NLgSBRCFe/wBP3msE2bJAQBUp2BCNuEN5KP6EpsRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zRmuK6Zy;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 649DF606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 10:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 649DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zRmuK6Zy
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1565102eec.0
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 02:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797936394; x=1798541194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5DhBAjYq2Ux2hvPbV1okwmlhqCdXE4k+q3HC3Fmysi4=;
        b=zRmuK6ZyOuuaPZPxVyU6cjcpCM43+18F/Mj8rul+9S+YOx8zZmNdo+etV6GEnDQasM
         1aQdlwQ08vBVj/jY1RgIaascwweFIuM5speXa+vHyWqDWsqfYAUHFwLryjwaE6UVKuMN
         HzDcUjEKxOGPCXZqzm1dTMtL4d6iowNhev8NLQ1e3Sn59e/seUTrZRFKucVdUrCx0bwQ
         LllNZxcHxEVWNViJ2aZfztB1CR22m1CJGbj/GoOfMG2aMvlhaKZHB8u46XiNyvoSWhTb
         PVHgJZsCnQWxmnD0Ims6LVU21YNCUQsotFcfAq5Ee6xa/0G/ugNxOrVCT34xOzo6X8If
         5icg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797936394; x=1798541194;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5DhBAjYq2Ux2hvPbV1okwmlhqCdXE4k+q3HC3Fmysi4=;
        b=u84i398YPY90TofHYuhM7Wtkz6SFCMCBh4425Kul+Kxx3AuOY0eCNLk5JoWGjeK0Od
         EpgmqWlL/1J4GNwI9nLcAyozzj1J6D6EK6V3kbTdYotR01I+Rr+aevGreyYS+UwxgQ/7
         kf42yLLyQ0RdolsVo3RhtF97RHsg0+Mj3OcMifMzcahtb60YHLNMIFqfsxGdOyYkOyLi
         JufhUVOesZSTfBTqwRae7s8ZqkJFu8W3G0VdLLA3O+tkGbHZVq2eTt8zsssJ8syA9Df0
         do61Ay0e53QbzvDT+shmodIyvBuUZw+cuuLiWJXDG+VQDdTBE3NC9YK8ZED687X41YRu
         wjDQ==
X-Gm-Message-State: AB4q+uEnLtmdZyft0ekc3plJO/tG7fYYELB6H1mZBrTl1rCmTuPU0/vS
	PWRCGRBfkntaqEgz0Ea88+moaj2ncqJWjQmr9xDzEwAgeq4VESa89gjP
X-Gm-Gg: AZFdTZc509W5JsbzVJ6CvgP8p0cClmtx7/aaCt6+BqRSuMOb43o6d43FDeXWqPL9XMG
	6b2RxutUXCjJ9DCEpPy8rzrFd7Mht6zNDMgRe2K49BI+3kZkKkarCroKQTDEcJITQVl7ANJN51k
	TWsqwRGdGakxos0bycmqaCd5YqEav6F0GH6G+SEdFS4meWGJMmC/2H+LCqViSPT6mBOFzQjrbLW
	5QwtFH177JLN7MjbY8v2+/CKkXOvnA2GlsQy4thZiWGA/RXp4BFdo0VVPNqp6dCAwGIINosdMc1
	7rzeWKSBoKdqmGN/KAcNY2lOnG8APSEcihyNkGXEarsKTuKI/M1rOnTpkoUEID7eE5QRRw0uwDe
	5JUEtuN30ndK/InmxOtO/ZbQBXHrRJUDJoHBcf9n1aKk9Cv+WOPnLJxlpOsJ1LmQfQC5ngFUeNJ
	MoPOgTNuoM0CJySbF0/1NUO3ZOjS9uGgRo2FfYii3ePPcvtgQ4EAgzYBdVeD14SBvf7FtzhGnVY
	ZvbxTKP3ulpWOIsmA0F1doKbdsM7BBuXNBdb6qjw1Jel7/S5/qhYEnv8lkPum2sTpMT1xQRTSYw
	jBYgDxhgH8MfrGoUj7WMVSGGwWIk4IdWmcjiFGuVdeOA6edV6N037JK8H+JQwjng31Nsvnjekpj
	8jA1qriEk1RWE+TYmBI0OjohRmOtAQ3fC5Me3ktseoHfczc40gah1yVWaew==
X-Received: by 2002:a05:7301:2f9b:b0:38a:9f3c:3daf with SMTP id 5a478bee46e88-38b27894a29mr2022107eec.16.1797936394300;
        Tue, 22 Dec 2026 02:46:34 -0800 (PST)
Received: from ub-linux711.fyre.ibm.com ([170.225.223.17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38acc1ebbedsm11044058eec.2.2026.12.22.02.46.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:46:33 -0800 (PST)
From: Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
To: hminas@synopsys.com
Cc: linux-usb@vger.kernel.org,
	Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
Subject: [PATCH] usb: dwc2: Fix kernel-doc warning for dwc2_wakeup_from_lpm_l1()
Date: Tue, 22 Dec 2026 02:46:20 -0800
Message-ID: <20261222104620.436493-1-chelsyratnawat2001@gmail.com>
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

Commit 5d69a3b54e5a ("usb: dwc2: gadget: LPM flow fix") added the
'remotewakeup' parameter to dwc2_wakeup_from_lpm_l1() but did not
document it in the kernel-doc header comment, causing a warning:

Warning: Function parameter or struct member 'remotewakeup' not
described in 'dwc2_wakeup_from_lpm_l1'

Add the missing @remotewakeup description to resolve the warning.

Fixes: 5d69a3b54e5a ("usb: dwc2: gadget: LPM flow fix")
Signed-off-by: Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
---
 drivers/usb/dwc2/core_intr.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/dwc2/core_intr.c b/drivers/usb/dwc2/core_intr.c
index 7d3e641806f8..aebb8e92dfb0 100644
--- a/drivers/usb/dwc2/core_intr.c
+++ b/drivers/usb/dwc2/core_intr.c
@@ -336,6 +336,7 @@ static void dwc2_handle_session_req_intr(struct dwc2_hsotg *hsotg)
  * dwc2_wakeup_from_lpm_l1 - Exit the device from LPM L1 state
  *
  * @hsotg: Programming view of DWC_otg controller
+ * @remotewakeup: Flag indicating whether to initiate remote wakeup signaling
  *
  */
 void dwc2_wakeup_from_lpm_l1(struct dwc2_hsotg *hsotg, bool remotewakeup)
-- 
2.43.0

