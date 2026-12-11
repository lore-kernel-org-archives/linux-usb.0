Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958531;
	b=R3snWvRVGP7a8CQy16NewShHvYxmvJDfvwyB2ddBxR0ZkPM3CW1EVrpCqIKNSdD8ZwWR
	 BEhG3YVABinGGzLyQevxtlM5AjH20cAhzdr16hi1X92lHVJwY052nIHVJGyoycbNjitTn
	 LtqqV1vMw6HLO2dG352Bp3YvhitlgsS9nspmbe41uvVAeS81tA7pdTFj9XCvDoaSiLNiS
	 f++nFlj8Rj48hZI4Hkc8/rN2gfobAARnpLN1W69MpKTQsHZbMjdJ8/ps/2FRKfrF0FzYW
	 iWmbqVhkd82oMdB7KmLZGA09j/d2UaQIduUK/DB8tYlOTpRA4LNibn8GVUM291k7iWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pUvV00U1d8KeMputt9rn9zRK6cETmiYoD+pCNkQoEqU=;
	b=r+q8bProhTFnEGkTrIPeIOr8hkjOAYDcN9t1CMFTOUPQhg7AUyXsNtHUEP3rh4MrWuEr
	 bNRWJz7r2bxjh8w1mFJq+pJINDuUFbvecy32OjShAikWYdmAKKbuvqp2Fc4OzlqXZspxr
	 NvN+CxLjf/z+PXnn8eZHiPTuu0WEMB72V5cNK1QOyAlOkt/hGrgB7od3K2+sXJ+vEWhh4
	 BY0DDh6fsamum7RvPR7dZM1SiuvUIQK60GhW57NlNEXy+WMJARFoaMrQKkhOtGBsPN0Op
	 1TFryESVMpWvJpb6lN2/TPeHtJEaDeq7QbmR9P+CLPSFR80wK0jUFOXjau8AHccneCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEPjLIRL;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A31606A329
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 03:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A31606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEPjLIRL
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386bd881d39so835057eec.1
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 19:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958531; x=1797563331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pUvV00U1d8KeMputt9rn9zRK6cETmiYoD+pCNkQoEqU=;
        b=YEPjLIRLyrsz9y/cWipWRu9mMMPJbKmP2EEKv+F6xuzAjCM07HrmSLAj90bj/38tjm
         BPCu5GqSoPtNgR4kvrXMG5qB3KdS408vJxmfguR2OYuGOZd+d8pbyRIU0hjmoh0j1dFZ
         cducz9iLkJGohVUkytR4oFM1UpbdPv9Rbnn6wDTnTX5yhuJwEBB0xQSCl2Ubf+KQTxLm
         gapYEKQrPUEuEUqtUI7rzRroqK0M2WSobhHMQK15lHxQJ0OEMtNMoY5alZh2hoDXOKDA
         Z353r8h3NMCsmY1Bp6NFDlAbvnmBwR7hVBRcLvh+AztSl6EuTn9NwMUKiSEmV0JVqMAr
         QaWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958531; x=1797563331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pUvV00U1d8KeMputt9rn9zRK6cETmiYoD+pCNkQoEqU=;
        b=XcIDVbigL8sgPk68h3JBQhgLFzrqJ/fI8N3i6t1cJH9ZcwfLsAjpGE4O8XvXUt4JAf
         Zas+E7WIV6vzZlOKQRX1HfuiSVGk/s+SZZ/+7joPVZh6nkJjVxGewpQnZu8TGRHUX3Px
         5CShuATb5HOn1kM/MUbMRPw/X6X2syGRV9jnEupZPU0xbi9PueRppHmO07Fxxb0DLOD8
         Q1VQLvcOAY89icKPvgcZO1eJOUJiKtBpRwZk7o0mmYavYwmqD9ecyrsVI9LyXfydWq61
         sastFb8T11SkXt05cQt/oPWpwnwo3Um4RbVwoTrMmy/2BPVcNqGE4+8MFHSL1V3dPlWt
         nNRg==
X-Forwarded-Encrypted: i=1; AL+hErEEe3afx2CLdk6tAiEXRLtEycw2B//vkybZU386LnD3p63/Zl1msTrMTppzCGTOumMkTjY1uPuXEwg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2RMD6Xa4yCSdVHuMk8uDnJU22EBnXWVW2cxUPDdQnb4Lxqvdg
	Xr5gm5C+UInh4l/uCGV9o4gOuZhH+XdlPQVHpcZKpNV7GQi6JBKjtVXpledrrg==
X-Gm-Gg: AZFdTZfeby9JFYy5sCt6r09HYFVm9gQ6JomaPCRg6PdAXV+r9bTT6sky7NLSjYa/arp
	F+M9k+XMERjKf0zycZhXBhO+7xFU+3x85fgRmhnTBg5vewe+ohO08ffW09osJe7DCeaFbhm4dBG
	pw8P0rdxRVvu8YXyUx++Agxr5ryKThaERx6T2Rxq3eWs40vXYNGsVFowDklTPbodnlJnpClmx+c
	JkVaaNUf7lSpekJocmNSqRbs4UAXAMER5eEiEml3yzrE/Rf2ph6SjdIA2QmRy7DdSnaw5eOllP6
	zKPit+5XecT1R7FxyZHkYjh/4CFLXmQn7G69VHciWKDkDJaP8oIzPndOsHA0L+SQm5xVmFx8fXp
	rxZqsuZyIO86EdNxBhYhZQD+uK7QTIl/IZtXxD5d2YAmDdv/jBFQg6Dz5WYcUA5STwnHFZjGdQv
	A3j5eL40R1uRlEvo7nOHxZZP9noB+HQEv5Tt00oANwoMpk9bW9CKPXMUi7x9yw8zQpoq0D7TBH5
	sA/31miqwojmnmG3DL6uMlhheWECQ1wRkXu1EKSula9kfo3DMHUJlXG1TbY82qKIdXHP7LY9c2o
	ToI22t2JykI9liSJRhSrA8riToiwUWxRmtqZUZa+uz9fOe7UdteZPy87m0xTe8D8P6vf5/AzDBo
	ubB135VSA+EJFCdTKKm53MW5ZlSaZ1F8W/DafhRa0evTvhVzEnb4=
X-Received: by 2002:a05:7300:3b08:b0:387:4cfc:7ea0 with SMTP id 5a478bee46e88-389e344f94dmr1307408eec.2.1796958530864;
        Thu, 10 Dec 2026 19:08:50 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7797929sm920007eec.19.2026.12.10.19.08.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:08:50 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v3 8/9] USB: core: quirks: Add RESET_RESUME quirk for MSI Claw
Date: Thu, 10 Dec 2026 19:08:43 -0800
Message-ID: <20261211030844.1379480-9-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
References: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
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

The Claw does not come back after a system resume and rebinding the HID
driver does not recover it. Resetting the usb_device does, so add
USB_QUIRK_RESET_RESUME for the four product IDs.

The quirk is device-wide. In xinput mode xpad holds a vendor-specific
interface with no reset_resume, so the core unbinds and rebinds it on
each resume and runtime suspend is refused.

Tested on a Claw A8 with usbcore.quirks=0db0:1902:b before the entry
went into the table.

Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/usb/core/quirks.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/core/quirks.c b/drivers/usb/core/quirks.c
index a4bcbe9c913c..c0852582fa49 100644
--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -469,6 +469,12 @@ static const struct usb_device_id usb_quirk_list[] = {
 	{ USB_DEVICE(0x0c45, 0x7056), .driver_info =
 			USB_QUIRK_IGNORE_REMOTE_WAKEUP },
 
+	/* MSI Claw does not restore its USB state on resume */
+	{ USB_DEVICE(0x0db0, 0x1901), .driver_info = USB_QUIRK_RESET_RESUME },
+	{ USB_DEVICE(0x0db0, 0x1902), .driver_info = USB_QUIRK_RESET_RESUME },
+	{ USB_DEVICE(0x0db0, 0x1903), .driver_info = USB_QUIRK_RESET_RESUME },
+	{ USB_DEVICE(0x0db0, 0x1904), .driver_info = USB_QUIRK_RESET_RESUME },
+
 	/* Elgato 4K X - BOS descriptor fetch hangs at SuperSpeed Plus */
 	{ USB_DEVICE(0x0fd9, 0x009b), .driver_info = USB_QUIRK_NO_BOS },
 
-- 
2.56.1

