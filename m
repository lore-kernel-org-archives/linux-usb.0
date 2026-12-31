Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798689890;
	b=PQMiGnzARXgBLOXu5XTgZSgAUzxDZX6PbA8EzLhu9WQXCek2qJ8lCioEDVe4D9i8FsQn
	 +RycvM5I0H/YwdpJfzRG7Pb1IkAaoxjhRv1a3UXy56QwSdXorj4+FzXQnIYyMOTpSjOsP
	 BqSReRNFYyYbjrGgS9aP2km2X6CczokyG5AzswYWlKHXmwB5qxtW1aMu0Lak5DjYcj29x
	 jdCg3RQH4YtBV47OgDAktnKa6u8Q/6QSZTfuaaiaG7+wGPCsy/hYbT5W8IIrQjHw1zaON
	 nJdiZBu7TR2sbKUJvwMV00wRGQgmcAbZ39El/fDgXUw38idr0lKE7rURKFDxoruZrdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=eUx561u0AKxE8gKFq5ZQW+MbI9/c6FzdmMrayxn8OYw=;
	b=Tw2kF/9Q5D5gRmbtklTlnQ5Ng6/cUkFqr7C0uZwTC96fZ/R9+s31aOjNhrLeua7I48Sg
	 VBxLklLMJ5rGfbp9bHRLWXjvWBtqCqlJN7j6RGrCPsg5wsNn9TtYmSJR6nkI2X5b9BPww
	 aXTNb953xz9BtqFPve5BmOxFsPYmu0XrAwA58+xSQrTO3Fr04X1cOUu/X1ffXc/TsQRzk
	 PnhVCGeDl4XrKo3R6IYLt5pySAFd2QhcGX1VwhEEzMrBGOBPrRPTrjk+zX/Jb3UTPAWil
	 pQ6XJ3KuQ+DZNlwe5WMIUnFOmW+Yr4fU2Fpc48sLHrXKepL2HJHz+Aeq5ls3Ai4O58A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=berkeley.edu;
	spf=pass smtp.mailfrom=berkeley.edu;
	dkim=pass header.d=berkeley.edu header.i=@berkeley.edu header.a=rsa-sha256 header.s=google header.b=aXKL41co;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5F9606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 04:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B5F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=berkeley.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=berkeley.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=berkeley.edu header.i=@berkeley.edu header.a=rsa-sha256 header.s=google header.b=aXKL41co
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1c00498b978so4485962c88.0
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 20:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=berkeley.edu; s=google; t=1798689888; x=1799294688; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eUx561u0AKxE8gKFq5ZQW+MbI9/c6FzdmMrayxn8OYw=;
        b=aXKL41cojjJySCkD5qBk5XbhW/l29yv9I520IKo6mvRiXdvAl4R8mlEod3Z1uVtGfH
         ojk5wL1ELioB6KriTiNqce5/6MkhhVIbTj9dR8ca4fSYnOJaQ+VTV6MIsbVbD8QxFF8Z
         UOacYmC2eWsdj6cWjHOZSqwuDUyVDcJyNiustBpEL7IYkppuQi8UxUj46U1p2mPN4Lb6
         /AHVbDKx3zE6GERa115k1Oyq+8w3FaftGz+Gs288fvm9mp9RoHQ7fd6pPuRs/pnfsKdR
         ytsZyG77k/8yrpIegELZxkqbGe8tZOgdstpbK5DOyRZJ6xUOBdB7dBfgmr8SfIZ5zXhw
         rGpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798689888; x=1799294688;
        h=content-type:content-transfer-encoding:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eUx561u0AKxE8gKFq5ZQW+MbI9/c6FzdmMrayxn8OYw=;
        b=sXfNAkw69kI8tPlhSilNpM7PiZ9WlM2gAWyvqoBpIsz628fQ6znd+nYG1quaeYByEi
         LV37VEDZbIztJXfAQWhIlGH9TUw91iZmNaP6swvqMyYBXT57rn8ae5bXOcJNMSzvkvEz
         erHWsSGZ9AAlvR6kNVHArZ2OkcY/SX0LGaUfbw9m5bhIxkusk5+NZBQaDc0JRKus88Jm
         78K3SL2SP32LjY2bycPI/1OIZWTGWKQEQvytAR1hczJY2GYyEFieIA0YwLpKzJSVl+qy
         kZZdol7V9r5g65tEavhMBPFNkYzfqjUyx7Rlw1rRJ4UMr/9fLhG5ZjqtdszHIzVXPx9G
         vD2A==
X-Gm-Message-State: AB4q+uHGg/Hb2WnHW3fFV0kYJHVJtNS86E6KDETeg4xmXAA6aHjcM+1V
	5z2pRPUKTZ+SF1lmD4BMB3tcinepJJbAAxzOdl0BUwPR/aqIeWFKlqpc4RbvNRgbQCu+DUlOrUl
	M/Nl6Ug==
X-Gm-Gg: AZFdTZeoe+jynVqVOfn7+5mVdal5oOa82T5wpVRyCyKXhYxFovqcB1DV+LfBSqmRs1L
	g0vyXGYv+66HO5PeKWwz2XiLaRtXmgX+QOSsijXEjQAyhLVYeE8nfAIlAvIAN7QV/OoPEjh0Ofs
	C8vAgh+miPBvKWea1MfX+geJmqLvoOmroHrsGRQoBLhsLhglWyrQC+AP0IydOXvRz6eLXrMe05H
	lNvHKck42UZz1t+EVGkXiu5jYuQx/PI0mwGFXSYC+qQEow8S0HZhUspjqtPGL7rD9v19x3vyvHy
	+8LyruNZvwnfmVLWUpxJYsA0mYX9l74uUKMpvEFPqJcSDak9GILlzrZVCIpw3nh7uXCZDwFj9Dg
	oylEiM1RlBTfEcKPGBcPeJ9K53mzHjMnhN+2vF44jA8v0YrCGA/Y7N5KuSc06+BndG65cMQPXQU
	n5Ebjzqm8vTmHmt48nwq/ij1P3zcWNESCocv2TjgqTpSdH9yEVxZ0hsYZrx0G+lrq5/n/Ou59rl
	13PRTRQ/WJF8yxIU2kflwtVtqPZJ18zFD+MWBv81YBSuvB5a3kfrj0JGbmKJKiYoD9x4MkKiYa3
	C6AsbIF9n9JdgvSX3C1wEiH1cVuop989cf3v+d5E4Af6fY2HebvUK9DpYZlRA3/zONb+GC5nz5I
	j2zkAQJKKanzbuS19J8N3E4xSqGmvyMNp6NMwl7MSIG0b6Z2fm5UwhG+DFCfqtvXPT+x9Fk3svI
	QhJZTJF+QGJAnS2XffMBrQM43Xjz56CL+mZtkA3onebbGsNhIxoFMxL4M+jp6fGzzwuz66NB/wB
	ke2vfyPGnisF1cuAofR/Sc=
X-Received: by 2002:a05:7301:dd94:b0:389:f4b7:eb47 with SMTP id 5a478bee46e88-38ad4b28864mr32987898eec.16.1798689887212;
        Wed, 30 Dec 2026 20:04:47 -0800 (PST)
Received: from pc-of-theseus.localnet ([2607:f140:7200:2:696a:f3cd:9367:9d58])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm57954800eec.13.2026.12.30.20.04.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:04:46 -0800 (PST)
From: Nathanael Atkins <natkins73@berkeley.edu>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org
Subject:
 [PATCH] USB: quirks: Add WINDOWS_CONFIG_REQ_SIZE for Razer BlackShark V3 for
 Xbox
Date: Wed, 30 Dec 2026 20:04:46 -0800
Message-ID: <nLdowYSRSCmLpWyaJ5o5BQ@berkeley.edu>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

From: Nathanael Atkins <natkins73@berkeley.edu>

The Razer BlackShark V3 for Xbox only enable battery info, eq, telemetry,
and charging state if they see a Windows like single full-length request.

The non Xbox version of this headset already has the
USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE quirk set. The Xbox variant behaves the
same, both with the dongle and with a wired connection, but uses different
PIDs which are added in this patch:
  0x0a51 (wired USB-C)
  0x0a58 (2.4 GHz dongle)

I've verified that adding these two quirks enables the control and
telemetry features both with the dongle and with a wired connection.
Without them the headset does not respond properly.

ChatGPT was used to help me diagnose and fix the issue.

Tested-by: Nathanael Atkins <natkins73@berkeley.edu>
Signed-off-by: Nathanael Atkins <natkins73@berkeley.edu>
---
 drivers/usb/core/quirks.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/usb/core/quirks.c b/drivers/usb/core/quirks.c
index 20669ade1..59301f719 100644
--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -537,6 +537,11 @@ static const struct usb_device_id usb_quirk_list[] = {
 	{ USB_DEVICE(0x1532, 0x0577), .driver_info = 
USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
 	{ USB_DEVICE(0x1532, 0x0579), .driver_info = 
USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
 	{ USB_DEVICE(0x1532, 0x057a), .driver_info = 
USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
+
+	/* Razer - Razer BlackShark V3 for Xbox (wired and dongle) */
+	{ USB_DEVICE(0x1532, 0x0a51), .driver_info = 
USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
+	{ USB_DEVICE(0x1532, 0x0a58), .driver_info = 
USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
+
 	/* Razer - Razer Kiyo Pro Webcam */
 	{ USB_DEVICE(0x1532, 0x0e05), .driver_info = USB_QUIRK_NO_LPM },
 

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.98.0




