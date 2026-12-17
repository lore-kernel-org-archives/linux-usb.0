Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533884;
	b=qyOPQKsZ2SoWt8ge3HME6Po+7orCR+BH+qiahzsn/TBXJ/YyoZ/xtkbuGofJTblRJVIz
	 laSMuGQ9KGgF3K9A4TQa5oD4Bt3d6r40XQ4MUuy+EpxZcJU86uxfgjbIQ5RenfWiDi3oF
	 c8+1/hg3AtBMk7tk2w2ROONO1WYvcjEnJo2oQ8fP2XnHaNO/UP9UakhZkcfluOw71cNAo
	 1eItbnLquOm0u86Rj2RXX2tx3ay2LQ0XaRNEyddlqbv2In9u/m/SA2O0dxE3sStWpr/RA
	 2WjiOcasVhPPObWleoP676pWf087P2d88B+5Zpp6J2MyxnBSz7jBTmzczyRNP6aEpaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=CDSDiRDCsMTp//G6FX7c+3Ms4SlOxylVFFUKkI5jaQ0=;
	b=Mo6z57r+nF1YkOarL1BWE5+10uEnnK0xOoI2P9hkWBuqNbpPKTIBdx67je6OPjoXLOQg
	 A8cXRtWbayphvYs2LxtRFfRxyx/awpCG9pVujKT3Hsn2UFY9kV68uyImfLVuC/nelapvJ
	 5at0sSHQi8EWwvOV+CyjO1C7p50J/UtxU2qZYioc7wVulfCbpRfaR0Z776hQBkffaCdUl
	 ewtAx2ZttAobh77MlAr7wcgBrJskcW+mA7V7f1NxHDcr/HPoDVxHWFYbUwtBKMjJo82ye
	 SaXe3cJYKNENElkpCw625cOpwwUg4m3OH82OptJ+OZNy97iQzJPBnCldEU9Lth569Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--madhavadas.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dmoBESF6;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0EE5606A32D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 18:58:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0EE5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--madhavadas.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dmoBESF6
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f26dd2165so317183585a.3
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 10:58:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797533883; x=1798138683; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CDSDiRDCsMTp//G6FX7c+3Ms4SlOxylVFFUKkI5jaQ0=;
        b=dmoBESF6OFyeaN6SuPv6fjsmRl7G2Msc/6KDADNX5aTSG91j1qiFnzR8RBh9waZ4z3
         9jTMto9DzWQs5kzAZpQDBq/KcTdcKutLInafRD5h4Z05N7FiVUzrln57Ep/F5r+lHrVw
         ADCeVbe7/XfzoYoxY6UNuxMUOaq4pFVMlzG56XfBB33sr2aQEfFd04QbKGs6CQODie+c
         PzFWxhJ1i8JJIioVRdAZRIC1XhJbZ6M2fMmAQUAIg8VahQayyXh3F4DWGPeyhn1xJzMO
         ijDI8yyWjpa1bDxTYW1rI4s6stUk3ZJoXazdonCqmPwh4LK3HigzzHYlIG0+FWscCCWZ
         ZBSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533883; x=1798138683;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CDSDiRDCsMTp//G6FX7c+3Ms4SlOxylVFFUKkI5jaQ0=;
        b=Y7Fd+yZxVMBsBtP6MOkF8KVLHPjveOmV4wv/qg0dh6ENR45vxTuuSfEP51+pTMwGRV
         +cMEgsgp1Y1HFE8Yq4R4oC4b8EUWiMOTRHUdevUMx8N/jWPeO9G3BVfDA4/0SBaWRKKA
         s7DoaFDx7Oioo0gNFIVJ+kF6Sa2gptsiVX2/7fAaq7wz2+4W0uIk5S4hlCsH+ylo8T/D
         b7Eth2cdSpSrzNqt/Dr8A9BfnQzT8asOSHi5SJXhLL+oKqQ4dG075h4Gt+XpWsKMhc+0
         Ny8SdRwU+sRxw7sE9SEa7YgT2BkmeUcCDjxtRoHd4zlMGDftH8KsXaoKQmYVaVqnD1KK
         6y4w==
X-Gm-Message-State: AB4q+uFalMTVXRVf3Sie93nPrKf5FnyBz/jAIeGhT/HZj2zAdCrqFARz
	wJPPf3wbOTJdjG2D0n6QeCWcNxUGzMVk9I9z+UJ3gyHjRQ4/3zyfvTLGXlppdeP1ELz6pXNNqfx
	qyg/KZ+oLFJOS7U2U6epfOw==
X-Received: from qvqh4.prod.google.com ([2002:a0c:fca4:0:b0:921:db34:3254])
 (user=madhavadas job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:a2d7:10b0:94d:81c9:82c5 with SMTP id af79cd13be357-94f1307d5a7mr391773185a.48.1797533882661;
 Thu, 17 Dec 2026 10:58:02 -0800 (PST)
Date: Thu, 17 Dec 2026 18:57:55 +0000
In-Reply-To: <20261217185756.3837321-1-madhavadas@google.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217185756.3837321-1-madhavadas@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217185756.3837321-2-madhavadas@google.com>
Subject: [PATCH v3 1/2] usb: typec: ucsi: Handle GET_ERROR_STATUS as a bitmask
From: Madhavadas Pottekkat <madhavadas@google.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Benson Leung <bleung@chromium.org>, Andrei Kuchynski <akuchynski@chromium.org>, 
	Madhavadas Pottekkat <madhavadas@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Per the UCSI specification, the Error Information field returned by
GET_ERROR_STATUS is a 16-bit bitmask rather than a single enum value,
and a PPM may set multiple error bits simultaneously (for example,
UCSI_ERROR_OVERCURRENT | UCSI_ERROR_CC_COMMUNICATION_ERR = 0x90).

ucsi_read_error() currently evaluates the returned value with a scalar
switch statement. When multiple error bits are set, execution falls
through to the default branch, logging "unknown error" and returning
-EIO instead of reporting each set condition and returning an
appropriate error code such as -ECOMM.

Evaluate all defined UCSI_ERROR_* bits with bitwise checks so every
active condition is logged, specific errno mappings (-EINVAL, -EPERM,
-EOPNOTSUPP, -ECOMM, -EPROTO) are preserved for both single-bit and
composite error masks, and zero or unknown error bits are logged at the
end before returning.

Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")
Cc: stable@vger.kernel.org
Assisted-by: Google Gemini
Signed-off-by: Madhavadas Pottekkat <madhavadas@google.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 74 +++++++++++++++++++----------------
 1 file changed, 41 insertions(+), 33 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 9e453d216c16..dbf3a80c9561 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -168,6 +168,21 @@ static int ucsi_run_command(struct ucsi *ucsi, u64 command, u32 *cci,
 
 static int ucsi_read_error(struct ucsi *ucsi, u8 connector_num)
 {
+	const u16 driver_bug_errors = UCSI_ERROR_INVALID_CON_NUM |
+				      UCSI_ERROR_UNREGONIZED_CMD |
+				      UCSI_ERROR_INVALID_CMD_ARGUMENT;
+	const u16 known_errors = driver_bug_errors |
+				 UCSI_ERROR_INCOMPATIBLE_PARTNER |
+				 UCSI_ERROR_CC_COMMUNICATION_ERR |
+				 UCSI_ERROR_DEAD_BATTERY |
+				 UCSI_ERROR_CONTRACT_NEGOTIATION_FAIL |
+				 UCSI_ERROR_OVERCURRENT |
+				 UCSI_ERROR_PARTNER_REJECTED_SWAP |
+				 UCSI_ERROR_HARD_RESET |
+				 UCSI_ERROR_PPM_POLICY_CONFLICT |
+				 UCSI_ERROR_SWAP_REJECTED |
+				 UCSI_ERROR_REVERSE_CURRENT_PROTECTION |
+				 UCSI_ERROR_SET_SINK_PATH_REJECTED;
 	u64 command;
 	u16 error;
 	u32 cci;
@@ -179,49 +194,42 @@ static int ucsi_read_error(struct ucsi *ucsi, u8 connector_num)
 	if (ret < 0)
 		return ret;
 
-	switch (error) {
-	case UCSI_ERROR_INCOMPATIBLE_PARTNER:
-		return -EOPNOTSUPP;
-	case UCSI_ERROR_CC_COMMUNICATION_ERR:
-		return -ECOMM;
-	case UCSI_ERROR_CONTRACT_NEGOTIATION_FAIL:
-		return -EPROTO;
-	case UCSI_ERROR_DEAD_BATTERY:
-		dev_warn(ucsi->dev, "Dead battery condition!\n");
-		return -EPERM;
-	case UCSI_ERROR_INVALID_CON_NUM:
-	case UCSI_ERROR_UNREGONIZED_CMD:
-	case UCSI_ERROR_INVALID_CMD_ARGUMENT:
+	if (error & driver_bug_errors)
 		dev_err(ucsi->dev, "possible UCSI driver bug %u\n", error);
-		return -EINVAL;
-	case UCSI_ERROR_OVERCURRENT:
+	if (error & UCSI_ERROR_DEAD_BATTERY)
+		dev_warn(ucsi->dev, "Dead battery condition!\n");
+	if (error & UCSI_ERROR_OVERCURRENT)
 		dev_warn(ucsi->dev, "Overcurrent condition\n");
-		break;
-	case UCSI_ERROR_PARTNER_REJECTED_SWAP:
+	if (error & UCSI_ERROR_PARTNER_REJECTED_SWAP)
 		dev_warn(ucsi->dev, "Partner rejected swap\n");
-		break;
-	case UCSI_ERROR_HARD_RESET:
+	if (error & UCSI_ERROR_HARD_RESET)
 		dev_warn(ucsi->dev, "Hard reset occurred\n");
-		break;
-	case UCSI_ERROR_PPM_POLICY_CONFLICT:
+	if (error & UCSI_ERROR_PPM_POLICY_CONFLICT)
 		dev_warn(ucsi->dev, "PPM Policy conflict\n");
-		break;
-	case UCSI_ERROR_SWAP_REJECTED:
+	if (error & UCSI_ERROR_SWAP_REJECTED)
 		dev_warn(ucsi->dev, "Swap rejected\n");
-		break;
-	case UCSI_ERROR_REVERSE_CURRENT_PROTECTION:
+	if (error & UCSI_ERROR_REVERSE_CURRENT_PROTECTION)
 		dev_warn(ucsi->dev, "Reverse Current Protection detected\n");
-		break;
-	case UCSI_ERROR_SET_SINK_PATH_REJECTED:
+	if (error & UCSI_ERROR_SET_SINK_PATH_REJECTED)
 		dev_warn(ucsi->dev, "Set Sink Path rejected\n");
-		break;
-	case UCSI_ERROR_UNDEFINED:
-	default:
+
+	if (error & driver_bug_errors)
+		ret = -EINVAL;
+	else if (error & UCSI_ERROR_DEAD_BATTERY)
+		ret = -EPERM;
+	else if (error & UCSI_ERROR_INCOMPATIBLE_PARTNER)
+		ret = -EOPNOTSUPP;
+	else if (error & UCSI_ERROR_CC_COMMUNICATION_ERR)
+		ret = -ECOMM;
+	else if (error & UCSI_ERROR_CONTRACT_NEGOTIATION_FAIL)
+		ret = -EPROTO;
+	else
+		ret = -EIO;
+
+	if (!error || (error & ~known_errors))
 		dev_err(ucsi->dev, "unknown error %u\n", error);
-		break;
-	}
 
-	return -EIO;
+	return ret;
 }
 
 static int ucsi_send_command_common(struct ucsi *ucsi, u64 cmd,
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

