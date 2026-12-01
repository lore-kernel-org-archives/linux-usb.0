Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110200;
	b=GFEZlJPxTqXpYy33uCv5S9syduR9y3lfpcM+SQjlXp2O/tr0IlPM0GzoSi9JOUlCD6eH
	 Y51uK1miGoHIA2g0TTQKzHxbL6WM8KVepsirbmAkzrCAGR1JKhGkCjac6bkBbwLmy2Hsf
	 nY2liDw9t5awBHnoXadyY6PjTm5O66wLkgMUDV4qD4ju4cG4iabJwmb1ira9dJCOarOSr
	 KNnOcf2PZveo2RwKVfkqlmTLIs/DqXXcFUTCoZN5+tkdvdYljSsQ2D+N5uJkIiCpfyJRh
	 OjYQzp4ejDqBKQZVE6hQEA1FfBMYakdBdZFjvO9on95+gFIrFLlN5u7rjq8OkFxpReA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2kckUWA1mwNK0q6ktC+1BzSfly+AgF5c2jnOKJ1DRds=;
	b=eFpsHzx+VqSZSzBvKit5rpcsudZocE0xHNRqPH+oQBYZKpkqKv5YkJfqqWKfNGxybjmI
	 W6CZqXiqFbyUVhruj4JeGN2wSBQgEG9i441ht5FnsZxgf6aIYHDcT0P92CNrVKbsWC/OS
	 vnIDUYAeoMR5BKezM/bmjCgr6CKPN2cU81MLJES09BE5dEC1H1saHPB7EOhTlRvl06r0x
	 oJXir4jfwKzed13Cqa3eeA2WhhxVq6fMu9hnlOZkJ3z2yViU4kT6JA+bKF+YbEkSIYmUM
	 KjShzZTQFwR3eXcz2RlF6n0Vh/V83dR2Ubbq+uR8bPRsfXooEva5oCxu+5EgbmV/hAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7jm8H6f;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99DFD606A690
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 07:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99DFD606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7jm8H6f
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cded48a6a1fso275630a12.2
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 23:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796110194; x=1796714994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2kckUWA1mwNK0q6ktC+1BzSfly+AgF5c2jnOKJ1DRds=;
        b=i7jm8H6f/ooPtZTj1dyIl3WStFO2pFUOMAq+lsqkK6cA5aAzBU+b9LpITQD8pAigw2
         ILnmuNl2+wAsDNmCVnsZ8AO1yYrHy1oyoY8UYonQh6S1U49XEL5Y6ZXwg48wwQDXRNo6
         v6KzWX/wPisorXImqar5Nr5uWdxYTr3dnNPWsBAvmvpX+G1SifRmA2Ncg8W4F9hdx4Ia
         C6k8pS0zIjDWYODRWO726vT6syR0QFctLco1JNE+rbmyftPZYNphSdPPDiUkjj9sM7S1
         1lAbYXHIvdX/dgQMeArHh5GmUiGAAtF/NZMddbJw3zGh+ZVimUyfyqJ+4aaEYnOlb0tC
         b4jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110194; x=1796714994;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2kckUWA1mwNK0q6ktC+1BzSfly+AgF5c2jnOKJ1DRds=;
        b=bcAbUeB0ESzV7NSp9V46dRbp+beCZoTzUv/zRKjEt+AtIbN7xpzm+gOsnPcrMO4tzE
         XFcfcoq2tmpTAKFGfLjW5h03AMClFAvuTlWePe7vggsZuGfA901gmicMxnnc+fXswItx
         vgRMn3z/QVAk2WEvlVV0n7GNCshS940IaoQ2LSRIdpUzov4WdQL7UDRCZhODjjGO2z3W
         beadGQM37Wd/VNOJHmI/U7kOsUFsdLOowIVsoDNzQf1GaifqsTbhq7NuENrrHwHUu52g
         Qn7y3thpL76s+6tzwSdKD1ROihvPmh50qrHCVkT79Cl58oT4G7CqRGrDel98/c/NTa0l
         e5Ug==
X-Forwarded-Encrypted: i=1; AL+hErFdEoiaxIgeLRuEOA7yce/cmgNbLvOQ13It0Aa3ORKTzbh+Ebqt+YGwq41gtMzpT8/m9gKb9kCW59o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Xl85ENZWi/QZd2d2cbBYpX769h+DDQi+dvM2/9NiH3VUg/ZJ6
	Ypo0PqrPJEqVwqCOOiefmHq38MPpJzQsvZKigQzse8NdmVxu+YTbqaI7
X-Gm-Gg: AZFdTZfrvikBMWqpur+x65V+eeKZKb7UCGFo9uqmsiDBE9fcxYg57x9RMqQD3WeXd3L
	MqPEFglbFszKLSMqmnEhRdNSosUqZyiS8z0h4+MCIOuhRgA4duHeuWzym8QGBdl8HnftBfIguEK
	xczBqZ3RBBcQ3D6qChRtcycQyxty//h+z2YO9Tn8gZWKdnqTyAr4zHrHC+k4JBY9eo2sPVuLXlT
	YoBaZeNZ9PN8ncwPB4xabMofIi1j1IoBkgIKY+QnNhrgM3/D/grRnAYYq6xH1wpVn6ZMIPTlPHt
	ZiRqNEqOnrG5YBvShtyTpbc5ZE/7PiuMxA8KcNokJ0zWEvfDQjilfQvBohC6PhJZrLAGFZyIlia
	tp67BCNQj50BvaS3OKt0aVSgaOIs4fEOSnuw2oLsqUCvQ4se9v1pk7S8vIz/gM1mw2X9RFXdWzm
	mKjw9YoFKC2EcjL6EBuxUZUWq+qiftZLqwQ7glnm8ryTVJ2na/6db6CJ8rmJnrzYMc6EXS94Wmz
	bgbOy3A1KSF2+oetyDZjjHAMwQ4ezwYt4ieMpsX4nNfdFAp8N0FsIz6/t/9df/uk2tfLvPJbdvP
	3n0ds+c2Jwdv8UFatsEdXQE/7w8xoZjqsZWNS22mqxdK
X-Received: by 2002:a05:6a20:cd58:b0:3fc:7f4f:ba46 with SMTP id adf61e73a8af0-4014ae7675fmr38906692637.2.1796110193810;
        Mon, 30 Nov 2026 23:29:53 -0800 (PST)
Received: from gmail.com ([1.202.120.172])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cbe173453dsm15947291b3a.25.2026.11.30.23.29.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 23:29:53 -0800 (PST)
From: Ziyu Zhang <ziyuzhang201@gmail.com>
To: rafael@kernel.org
Cc: pavel@ucw.cz,
	lenb@kernel.org,
	gregkh@linuxfoundation.org,
	dakr@kernel.org,
	johan@kernel.org,
	linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] PM: core: Do not wait for a device's own completion
Date: Tue,  1 Dec 2026 15:29:44 +0800
Message-Id: <20261201072944.73205-1-ziyuzhang201@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

device_pm_wait_for_dev() waits on the completion of @dev when the
subordinate has async suspend enabled.  That completion is signaled only
after the PM callback of @dev returns, and dpm_resume() reinitializes it
when the phase starts, so passing the same device twice waits for a
callback that is still running:

  resume of D                      device_pm_wait_for_dev(D, D)
  ----------                       -----------------------------
  device_resume(D)
    device_lock(D)
    resume callback
                                     dpm_wait(D, async = true)
                                       wait_for_completion(
                                         &D->power.completion)
    /* returns only here */
    device_unlock(D)
    complete_all(&D->power.completion)

The wait has no timeout and device_resume() holds D->mutex across the
callback, so the resume never finishes and D stays locked for the rest
of the transition.

ehci_platform is the only caller in the tree that can build this pair.
ehci_platform_resume() takes the companion of its controller from the
device tree and passes it to device_pm_wait_for_dev() together with the
controller.  A "companion" phandle that points back at its own node
makes both arguments the same device: of_parse_phandle() returns the
node and of_find_device_by_node() returns the platform device that is
being resumed.

Return without waiting when both arguments are the same device.  A
device cannot depend on a completion that is signaled only after the
callback it is running returns, so there is nothing to wait for.  The
other two callers, in usb/core, always pass two different devices.

If two EHCI controllers name each other as companions, their resume
callbacks can still wait for each other's completion because the device
pointers differ.  One option for ehci-platform would be to skip the
wait when the companion is another EHCI controller that points back to
the first.  This would preserve the existing resume ordering between
EHCI and OHCI companions.

Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
---
 drivers/base/power/main.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/base/power/main.c b/drivers/base/power/main.c
index 88a31e09e4f3..16506c1fac8b 100644
--- a/drivers/base/power/main.c
+++ b/drivers/base/power/main.c
@@ -2401,9 +2401,15 @@ EXPORT_SYMBOL_GPL(__suspend_report_result);
  * device_pm_wait_for_dev - Wait for suspend/resume of a device to complete.
  * @subordinate: Device that needs to wait for @dev.
  * @dev: Device to wait for.
+ *
+ * A device that resolves to itself is not waited for: its completion is
+ * only signaled after the PM callback that is running right now returns.
  */
 int device_pm_wait_for_dev(struct device *subordinate, struct device *dev)
 {
+	if (subordinate == dev)
+		return async_error;
+
 	dpm_wait(dev, subordinate->power.async_suspend);
 	return async_error;
 }
-- 
2.34.1

