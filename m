Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159292;
	b=bC9e3wrDii+r1pxPtB/ZdeB0ifH022XufZmZy1gSSonzGW3O/qVgsFd6OWtW7AVX/ZBv
	 jl8hf+de49L2CJRnSRa9oJ3+vUZkHt82rp2fBWDl67kAR0K/SEW7+yhoeZxG24Kh+BooT
	 I6quZbKYzSk49CLRm95eQh63LRTvAKTylj8x15SWyOycfaGMLw/fgijEz3HoZXkRlT5gJ
	 v4/lIYyH8lszuBSLU59JC5ZL3ced49X7v0OOhGP6dQBCSHnbgWPaUpd8vFFbPEvb4sDud
	 HrF0ofvGP4b7QqviQwJRIRuqgbDW3HZr3AaCdjOyqGMR15Wh2I397nTJQ9cLY6bBF7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Xj3lOxRA5Do248/Q/d3aMJu8DPwmBDlamzgzyFxwPlY=;
	b=lSauZf/naOuIjDLrGC+qteb7q4/KGpUJv8RLAJ89hu7d2uNty4uFnIO6mhzyqh1Kc/vX
	 sbxEWPrGfRh1PJ5bSMVBlFA+vHu70BoILtH45XyrPiwngxz07yqvfNBGYtCo6fLFCPtF6
	 7ST6ImsvEwMgWOfl+j8YUdECkbL7qT+Pm1Zt4WkPbiNcQ1h2+57liYQR3lChAePob3Kbk
	 eaIojICDDTlgjfa8+pX7G0TX1YH6vIi3VrtEHobqifR3UPILLO4HDSd+OnwkB0jMKn6ST
	 zmbNJx7lZQTZ8oqff60e9qjfsqgE2v1kLp68onZwlaOyOMnuepyHMXAz6nB9knyyx/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwV98kvW;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD0D606A327
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 10:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD0D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwV98kvW
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38431138772so3290050eec.1
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 02:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159291; x=1797764091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xj3lOxRA5Do248/Q/d3aMJu8DPwmBDlamzgzyFxwPlY=;
        b=uwV98kvWUZHJ9MReIIs6/qku2uFP/L2RiM3YMVlA9vkifCrtlwvacNHCwjwDAuV//v
         dY/JMmuXUgnMf6XFmCfr5SYpFfqYAs0lkZ59wI/jNEaUinYxZFJLEDV4Y/jXo1nn26Mm
         82u/eWPF+7fCqVOQ8s1dDG4D3ArCpxl6s697dg+T3gpZyTlvlHfB8T9OTcinHBiapjqo
         Nnl7agBmLV/n/pe8MplAJKYD8XtturqRcnSpyQkjfdsb06jpXr4v+PFnLJ0VBIT78/1O
         qErKnYnkcWcLk5IPeLc9Z4Y7zT2/hoJRMH1YCLfzcaGW4jrypckesvNaO2cp/mLq6/fr
         zDRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159291; x=1797764091;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xj3lOxRA5Do248/Q/d3aMJu8DPwmBDlamzgzyFxwPlY=;
        b=oHnKPSIGnUAv5L6RRSYRlMEPEFGuRmwb6U68m92FvGgnNILNJKkPwP7bChI0U5a70f
         dP66BZlxisRDlOBOQ3OkqObRr8iBCvVHmi2qIQjzswK3vhKdJGSWniQLf6OhO5MptEoD
         60sxgSUjrgayD37SIQWvWGlNm17QqEqG8Vd2zP/I1FI3GN5WsSstVoi7x2mVR0unNFDe
         DqGtBPbiA3iG673DYA8rQi3VCpJ/PPPlyDZeuYiHjSnBY876OLl4Hmcja00F5rbiG5Cw
         pU61vjSZdUgZ13SSBp1jEEkPT0gbX7wzMWJbKidLoRCMFKQfGkESCrZPPTTPpOPS52wY
         PULA==
X-Gm-Message-State: APuU4Z/fLCIVgDzxtJPW8MvxQNqBmT5cl58Xs8IgvCLhqr0wW+673Cp4
	7pcmxQCJH3jgtO/D9sd39u/1ksji9g2X6v0+LJRohqXki0C4suUKRku1
X-Gm-Gg: AZFdTZeNlJ3ly5iBGA2Dlr+q07CR8qhcj6Qx1YzZR1eHH0SqV03/KMXJhyJlzKFgdt5
	99L4IGUf0GDaZPGztuaj1XKmN1oI99weY1WTnrEE0rmS8l8CJdu9E1AVpDsURCRh6vt2LNFwgpO
	defq7NPLzZ2OOe6rhaIttLAKkkK0RqSjasqwxat+CLA6EPIIaBANxDXD8XywKn4goXMbmBCZTdY
	zWCY3E/BiSUlYm98ZgWkyi9a+NsPStPV1Sb0wprE4ojDeGAEZyLvJXKxgLmLRMdXGtl26lfC/gE
	wtAtMxldx8Cy3LWFf86BHr+4eiHU7K21E6wPoLDMT7hO5+vAfuNfZhQ8/1Q9J0OG/kXpbOyT6bK
	jN6mzSFlH4gIKolDNy94VaEX00F0FsjQpNkjd8/uOdKlgaw0r0hIdHVL4PR98Hn8i+edQ9yPsMd
	PIGnwl7cAtdAb+e5G5SYbdBhFttFKGvoq0FuMyOWY2xFLLS/e2tQZn21fpYdR+lFtkcz021UvSW
	bq6C98Qa6rqI6SvUuRZ88Y1+06fNL8SzxAi6T5vVK9WMY7LS920IMtXFpivl0LUgpQpiiEWd7Ez
	toBVKqZdz/pz0A6vOe1hglASBu9+in1siCOU6n/P
X-Received: by 2002:a05:7300:80c7:b0:382:c1cf:163b with SMTP id 5a478bee46e88-389f641ba15mr4445332eec.32.1797159291247;
        Sun, 13 Dec 2026 02:54:51 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm21046356eec.19.2026.12.13.02.54.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:54:50 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	hansg@kernel.org,
	sakari.ailus@linux.intel.com,
	antti.laakso@linux.intel.com,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: misc: usbio: check the control reply length against the received data
Date: Sun, 13 Dec 2026 10:54:27 +0000
Message-ID: <20261213105427.240866-1-vineet789thakran@gmail.com>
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

usbio_ctrl_msg() checks that a control IN reply contains at least the
packet header and that the payload length the device reports in the
header fits in the caller's buffer, but not that the device actually
sent that much payload. A device that reports a longer payload than it
sent makes usbio_ctrl_msg() copy the stale contents of ctrlbuf, which
still holds the request that was just sent, to the caller as if it were
reply data.

usbio_bulk_msg() already rejects such a reply. Do the same for control
transfers.

Fixes: 121a0f839dbb ("usb: misc: Add Intel USBIO bridge driver")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64) with dummy_hcd and a raw-gadget device that
    answers PROTVER with a header claiming one byte of payload but sends
    only the header: probe succeeds before this patch and fails with
    -EPROTO with it. A device that sends the payload still probes.

 drivers/usb/misc/usbio.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/misc/usbio.c b/drivers/usb/misc/usbio.c
index 7b5f8669aee3..53f7a7939a57 100644
--- a/drivers/usb/misc/usbio.c
+++ b/drivers/usb/misc/usbio.c
@@ -202,6 +202,10 @@ static int usbio_ctrl_msg(struct usbio_device *usbio, u8 type, u8 cmd,
 	if (ibuf_len < cpkt->len)
 		return -ENOSPC;
 
+	/* The device must not claim more payload than it actually sent. */
+	if (cpkt->len > ret - sizeof(*cpkt))
+		return -EPROTO;
+
 	memcpy(ibuf, cpkt->data, cpkt->len);
 
 	return cpkt->len;

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

