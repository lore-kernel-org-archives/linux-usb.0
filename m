Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066468;
	b=ZsGcjGAvPDk+ayijkDHVjJCaWfrD7dBAr3dF82OtS7wemv6oe3Exgsy7RjdVI16VaWVd
	 gnVfq6/7guF7Gb/mNwVL1hpJdTzMn+ObCaT7e8zP+oUKIp7kH5XFUz1btmUoTDm8Qgugk
	 gF79V81YIHCSHuTOhbxiOcDfkFwTDxRvMtHawm2CZgh9TZRfpVHxOLIq1u42nmCsutFlL
	 4YhQOAubNOmPLR+JWnwZaIFvKjljlKL4k9lgDpwXmnBJSK3R4wCkfsDwDQtQAtKCGt/ec
	 aSCLc71p+COpYoYDIM4F0GpFGhiPVTruAf9Xa3QDepMuTISSAhcwRY/XAkD9oXmUmUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066468;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LaOx8GV/NtN6DGpvXvAG8ctQiNdacSpVAuB2OsRCTlA=;
	b=PlZijL/yHbcygN9/mSBeY9lJ32zGRdtmXI26wq9U3K2uZUcsOW0spxlMlbIB3lz7NSFo
	 yRH4O19ZFts+v2WccPLio7pem2wiXTSfhoHjvHG0061Q0Bx08lELhDKvW9kYB4pXfDBQ5
	 wL4G/l+YzcO0Yo2pvAbGq4ms+aJpTo2ayCjX+TnniJXfSC7iQ3GxEkKytP9Zmit5usxLY
	 rwPo+tEUlDmYalbH39WX5Zgu2w8oMe4QbmQeiXlYyWOG+7gD1sZbuBQHhjOc6tV9NByAZ
	 D+WDHajOU22IsCTTc1+uRbUKb6RYyFwbkYWRoIUmzfB9KRimBmuIU/nkF1m96bERLNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gahingwoo.com;
	spf=pass smtp.mailfrom=gahingwoo.com;
	dkim=pass header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=J00gVjKQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HGthwoZI;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F40606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 22:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F40606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=J00gVjKQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HGthwoZI
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B1CF57A0164
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 17:54:26 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Wed, 23 Dec 2026 17:54:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm3; t=1798066465; x=1798152865; bh=LaOx8GV/Nt
	N6DGpvXvAG8ctQiNdacSpVAuB2OsRCTlA=; b=J00gVjKQc1jZpsFh9m5vCWwXyB
	fD81gv1uxxsnQuin4yKnGbo3ZhcKXB91XB0E4oUDVx2O6jHyZDcIPy+/iSLHxUnF
	4w8HKcrVvFpM0uacJ4OAJiE87APlLtzuJFSk5QT8ke8t0YSENP/62ydJ0hJTFJso
	azurjyyTrMxcC+GpH7z2qHfiUAwe6BeMgHLm5Oyq0GqE6FOr5k7tMxjGIgp9t07e
	H4UV0rENx3qMucurDMmKIgw+GMPbT1V0NM1fVJO3A/2IheiGX2hWou+/Ew/1q3O8
	wut2nYFY+6NX9/8FATd4rODUkVSXZou4f/OVlpt9UhgZ5HkDifJlth8vw1Ww==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798066465; x=1798152865; bh=LaOx8GV/NtN6DGpvXvAG8ctQiNdacSpVAuB
	2OsRCTlA=; b=HGthwoZIxoEG992blzWF/pHIY+UhOl/Bxtb/AAfLCxEKBUs3uEv
	l82E+/NxPI1OJZrmI5/y7BQSQRyqtkG1VrgvRK+gPJHcsra7tI3XkhKsYUl9eXR6
	K7LKpKmI0YfOyv8pIxSQZJN6Qfg9kFbORBfi5YEKxwilaop/MjOyotkhKrYu0BEe
	/SAgSI1a9JvpTgzNFNDubyh7rKrOEFoeE+eKL3HHDJcvku0vwNUIkUKjvOf4a+Gb
	7D9kx3C8hAFTuElV6ExOk0PTc8BPHAR4pGN0q7ePL1kcUl+ZZzq0ik346dxG7jP5
	hauHm2nSBtUlUZzevKahJPRWPgVEUfjVUVQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798066465; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Jf1qMoiR5QcYs07ORbuQ4KM5b0ZT7dm6uc4sA/ZcaGz1oQZ
	H+wqlr+gDhmlYakcPrU3SnW46uEnveGenfKgua6eHHlvK17RPsgtr5JARwmUx78l
	0HqSsQD5T9yVsCpu/tAz+sZ1hSsdLX/BoMhvqlwq+uS9m9NQSMjKQbrXxW5GC0bm
	ThvbOI/7hE0LRNdiZtj7RxHz3iLCwedpfnjMFp7d3jLVV8NjPDxugDOdP2Fg8nMx
	ifzZgKAf1eAYH9jeBWewEeZodrpjt4oWGuIzGsVCatCV0+/5SRdaFJyNFySWKF/7
	GZrH2eHb5T3bGPhFA6cvBCnZRGeK3TqZo8fkKtg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:yZ21q0dURUWdKs8O+tMsBdQKRVuUDCxTHxTF43tJKGM=:rAh3fRoOs6yOlECb8nj3GT4DeHjJotLBanBCZxWvZ4U=;
X-ME-Sender: <xms:IVEsa6cv5fmc84M1XUdpuCPuphayzaEdL3h1ijsPj2NyMGzcS2v0Nw>
    <xme:IVEsa-SzpmEHTLjkCLbfbUD3UdUhTZ-xX_lhiKIR8AmYQufUraqUiWNnC-sv0HjTO
    -LapZevZBq6WOwr8w0bJpim2HfKDY4APuHAcMt6jYVr7t2P6xYsW5s>
X-ME-Received: <xmr:IVEsa7bLo1vUQ-_eNxAYYhDA0h3BqRmbuyRbxM4IBEaCgxLGNkNV40xRfXNQVOe5_21XyTsxhVhHB6BT7NOJidm90lI2OD1jay_sKbgZYg>
X-ME-Proxy-Cause: dmFkZTGT+YJl7maRnLwvVrIZKom6Lv+70s4xY1WOsJRnKVvCTFPUOOWuHYSLmKRRwoBrf7
    csB4h8uxZy3SHVFP5eTMgwyb7rfbLI6BZg9NdrbUltwfYJSArojt9mWpBtkpAzUwR4S1gW
    ecSMds4wu3OUhHuuTBz84WdWrWVWWdkgta7Rg66A71cRJui4+DDzxO+hm9W+pB8E3Yn+RF
    e+2qbTq/BzyMemLz7wWkUcb37VCvkgPhUWuGs3gtXVL71bhIkr+cBDbzSTkS23DkR0q3ku
    vOjFBOMT/jFWFzWKVMIyObb4cYS0xaCHL4kzPqDfuF65tCtZZrPxG1R5VwWjP84bqWVnHR
    /mH4gHPITMNxoNB+MhC1iyixOfi/6FOfLQ7mOrV/rGNqXECOrfw5+k1q/lH9MH4IQVxoeJ
    N1Y5xijknfDfOXC19yYPvaEtLceDO1ZaX6E7E4u2qsY229bgQpn0+LTTNVCvHdQzcOmYF+
    vx8Vho3xd2IDt868JCK958j0rUJ5fDoqJp0RJGW/tXRFLLMqTqAK4O+JSRaGkszQcWT92U
    4/430kPMsWCedVptgS3hHVxDho9OOxCeKwFaSHHvAL5KsoTNEtpBWodOYVcd0Kf90UXvZo
    MSxXmtmecDcJmzZqS0t+BCN2ZnXb0uY2RTHpTb4Qg/50QzKFCw0bDTYfDYfw
X-ME-Proxy: <xmx:IVEsa5c79FsC1hfyCs1APmsuw8_hl5z0cqyr_LX0a7LRL87Tu2cdDQ>
    <xmx:IVEsa0LHRwmjSj03ajJqK5sEuC1YnqZTS9WmNDJmDEPGE7PyWj7NfA>
    <xmx:IVEsa-JAVtKjrpOsAiv9RhrtI_Uj63phHBu9u4ZXFJI04f1eUwhCCQ>
    <xmx:IVEsa7U6mwFbcO91YlwMbD7bcLvuUQCaywYzTA8nqHuLX7I_C93QKw>
    <xmx:IVEsa7b9q3-KmXnE7PnK8FMasq70UrMJOpLkd2rDckNYP_a1sAuME2N6>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 17:54:23 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: heikki.krogerus@linux.intel.com,
	gregkh@linuxfoundation.org
Cc: aiyengar1990@gmail.com,
	sebastian.reichel@collabora.com,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: typec: fusb302: Don't stop toggling at a lone Ra
Date: Thu, 24 Dec 2026 11:53:59 +1300
Message-ID: <20261223225359.57126-1-gahing@gahingwoo.com>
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

A powered cable with nothing at its far end shows Ra on one CC pin and
nothing on the other. While toggling as a source the FUSB302 stops at Ra
as well as at Rd. fusb302_handle_togdone_src() finds no Rd and restarts
toggling, the chip stops at the same Ra, and so on for as long as the
cable is plugged in.

Set TOG_RD_ONLY while toggling as a source or dual role, so that Ra alone
does not stop it. Rockchip's vendor driver does the same. With Rd on the
other pin the driver still measures both pins and still sees Ra.

This needs the default Rp current while toggling, which the driver uses
since commit 59e4dc9e1f8c ("usb: typec: fusb302: Toggle with the default
Rp current"). With a higher current the chip still stops at Ra.

On a TaishanPi 4M with an empty powered cable, FUSB302 interrupts go from
68 per second to 0, and those of its I2C controller from 3800 to 0.

Fixes: c034a43e72dd ("staging: typec: Fairchild FUSB302 Type-c chip driver")
Cc: stable@vger.kernel.org # 59e4dc9e1f8c: usb: typec: fusb302: Toggle with the default Rp current
Assisted-by: LLM
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
---
Based on usb-next. Tested on a source-only port, not on a dual role one.

 drivers/usb/typec/tcpm/fusb302.c     | 28 +++++++++++++++++++---------
 drivers/usb/typec/tcpm/fusb302_reg.h |  1 +
 2 files changed, 20 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/typec/tcpm/fusb302.c b/drivers/usb/typec/tcpm/fusb302.c
index 67f2993..bf4d8fb 100644
--- a/drivers/usb/typec/tcpm/fusb302.c
+++ b/drivers/usb/typec/tcpm/fusb302.c
@@ -520,7 +520,11 @@ static int fusb302_set_toggling(struct fusb302_chip *chip,
 		return ret;
 	chip->intr_bc_lvl = false;
 	chip->intr_comp_chng = false;
-	/* configure toggling mode: none/snk/src/drp */
+	/*
+	 * Configure toggling mode: none/snk/src/drp. As a source only stop at
+	 * Rd: a powered cable with nothing at its far end shows a lone Ra,
+	 * which is not a connection.
+	 */
 	switch (mode) {
 	case TOGGLING_MODE_OFF:
 		ret = fusb302_i2c_mask_write(chip, FUSB_REG_CONTROL2,
@@ -531,22 +535,27 @@ static int fusb302_set_toggling(struct fusb302_chip *chip,
 		break;
 	case TOGGLING_MODE_SNK:
 		ret = fusb302_i2c_mask_write(chip, FUSB_REG_CONTROL2,
-					     FUSB_REG_CONTROL2_MODE_MASK,
+					     FUSB_REG_CONTROL2_MODE_MASK |
+					     FUSB_REG_CONTROL2_TOG_RD_ONLY,
 					     FUSB_REG_CONTROL2_MODE_UFP);
 		if (ret < 0)
 			return ret;
 		break;
 	case TOGGLING_MODE_SRC:
 		ret = fusb302_i2c_mask_write(chip, FUSB_REG_CONTROL2,
-					     FUSB_REG_CONTROL2_MODE_MASK,
-					     FUSB_REG_CONTROL2_MODE_DFP);
+					     FUSB_REG_CONTROL2_MODE_MASK |
+					     FUSB_REG_CONTROL2_TOG_RD_ONLY,
+					     FUSB_REG_CONTROL2_MODE_DFP |
+					     FUSB_REG_CONTROL2_TOG_RD_ONLY);
 		if (ret < 0)
 			return ret;
 		break;
 	case TOGGLING_MODE_DRP:
 		ret = fusb302_i2c_mask_write(chip, FUSB_REG_CONTROL2,
-					     FUSB_REG_CONTROL2_MODE_MASK,
-					     FUSB_REG_CONTROL2_MODE_DRP);
+					     FUSB_REG_CONTROL2_MODE_MASK |
+					     FUSB_REG_CONTROL2_TOG_RD_ONLY,
+					     FUSB_REG_CONTROL2_MODE_DRP |
+					     FUSB_REG_CONTROL2_TOG_RD_ONLY);
 		if (ret < 0)
 			return ret;
 		break;
@@ -1390,9 +1399,10 @@ static int fusb302_handle_togdone_src(struct fusb302_chip *chip,
 	enum typec_cc_status cc1, cc2;
 
 	/*
-	 * The toggle-engine will stop in a src state if it sees either Ra or
-	 * Rd. Determine the status for both CC pins, starting with the one
-	 * where toggling stopped, as that is where the switches point now.
+	 * The toggle-engine stops in a src state if it sees Rd. Determine the
+	 * status for both CC pins, as the other one may have Ra. Start with
+	 * the one where toggling stopped, as that is where the switches point
+	 * now.
 	 */
 	if (togdone_result == FUSB_REG_STATUS1A_TOGSS_SRC1)
 		ret = fusb302_get_src_cc_status(chip, TYPEC_POLARITY_CC1, &cc1);
diff --git a/drivers/usb/typec/tcpm/fusb302_reg.h b/drivers/usb/typec/tcpm/fusb302_reg.h
index edc0e4b..e3b2630 100644
--- a/drivers/usb/typec/tcpm/fusb302_reg.h
+++ b/drivers/usb/typec/tcpm/fusb302_reg.h
@@ -51,6 +51,7 @@
 #define FUSB_REG_CONTROL1_ENSOP2		BIT(1)
 #define FUSB_REG_CONTROL1_ENSOP1		BIT(0)
 #define FUSB_REG_CONTROL2			0x08
+#define FUSB_REG_CONTROL2_TOG_RD_ONLY		BIT(5)
 #define FUSB_REG_CONTROL2_MODE			BIT(1)
 #define FUSB_REG_CONTROL2_MODE_MASK		(0x6)
 #define FUSB_REG_CONTROL2_MODE_DFP		(0x6)
-- 
2.43.0
