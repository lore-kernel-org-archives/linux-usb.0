Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623415;
	b=ePJqJx1RqxgMpsJJfZ/4in1WbDKFbSlUuGKqyishqgdUBsmcX0B+dMbSMPYXJBdY3tGX
	 1v1y6GYbFWIjjZ8UJgdlrF+l4RSBlxjHzg6+YUpiUeGNnsIgekGTxIn9wHTozw7CTtuB+
	 uS2iEDf4N/QGNuWKkpmG2d0/2cvWIjIbK1QXjPBYwNCYnuSYodzePzTDbcVcXpM2gfwgM
	 cBR9Nx3xR/SSk4e4tIPN96NKWqKVtkn3btACXe9ZJJjUWO4GhBeFwL+dzH+8WscaFIDxy
	 Gb65kJroAN3EYqYmbJRxAOnn/sd1Da7zHmTIrGUpJsV+QOL+gkvpTW6c6fVrpxK+ghg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TGiIw4cqxvhoSyj+8cn0+Ff9XqnYqEvKlYNUtvwanME=;
	b=s3MwovpytuPy1cAAE7o55ZJlArsq3yKyAKJiHR8+WF4N8uGW577YuzB+MfFDIh6+uWhE
	 OT5lqa+EoCjied/fIWmz8yR8dZoqCyxNXLSE2PULG+u8QmRvNP6mrAKHK8i9dlEMliYVB
	 UwIgvBmZMv3I6rdBfo3ecTuI0N6gHLpNEERmO4Q/5s16GaSkYRhiWs0CeBSEQCNIGlbzv
	 kE+z1jeN6R46vdRRp2MBVcaqFQv+iEqmBsFnlH8GbodA6j6W8pHnjyx2eUk6XVmVv5QUm
	 0+bJXFa1/nnX+jdIQl3ggxzP09DnjGD9kJpOfW7ReP82yMFWgXjtY+hbkgiXnJl39fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TWW1a/kc";
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D43606A31F
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 06:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D43606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TWW1a/kc
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b626b43b0cso183699a91.0
        for <linux-usb@vger.kernel.org>; Sun, 06 Dec 2026 22:03:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796623415; x=1797228215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TGiIw4cqxvhoSyj+8cn0+Ff9XqnYqEvKlYNUtvwanME=;
        b=TWW1a/kcG4MZZtTH7AbT+TAyNjFb0bLfDrrUa2C2KVEGRNo45bGFWYkY2/ocO0SNAX
         wost1VYUsKwyWhd2qfJL2PXIrAmHF0pE+qJ1mYCqMgXkFbP++LREdpmWusnkUODsRPZC
         LUws6MPgdPH0ciBSRIZNECI7jNA4jRr7ufTLfSOK0oEtr4C0B6zQWmFI314fCbz9A7jC
         /lvNZ8mGyPXDvFRqgbJVsjhUpSMMYO4wnzDb1aQjivjwFNRAvpgkBS9BZGmQn8N35jrD
         ffV87Chsg9uS7Hc+ySxjRdDaY5LnyZsZMH4gsmWGwVvMxQCg1l0LeejHm1SB3cfGwTBz
         NfSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623415; x=1797228215;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TGiIw4cqxvhoSyj+8cn0+Ff9XqnYqEvKlYNUtvwanME=;
        b=Ejn4IDaoPV+KGjmKDGuw7q3ctmiz371eV2CQ5avUTkSIBZSCQU866+nEIgZ2sT8tGV
         QfcqJtev/4vC3QM2iAGjvOWw1W70BtX7xtQulmKZ9VpJNaZwgCXFSqNF8par432yZEXv
         M4bqE0EBefCQZJrMTNHsqI+QNytuvU+/UCpJLbGTJ1n55kcLzb0Hh9Ka4ejaNQLr8lGv
         WBQ5k7ROL3R8sFycaC6ji3Yf9SIaWyJQ4gcjfUbHaYCB1tXEwGPTrDpdA9xu/pK2dvXu
         6Lnkh0Zb/4KFtEv7E6hWcGXvYdWiwD7b1JdDHeF9j644jyCNtFcgIZ42cb1kOF8/ALv8
         eaLQ==
X-Forwarded-Encrypted: i=1; AL+hErHBv6pJI77jAxFs1Zn1h0z+ozJhFUG0ECuX4m5iGJd5y2GehNf7nbTmZoEHS9hBAaXNN294CQh8Zcc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5gwleuCffNytujL96hT9piI2td+VOyddJAkFe+96ImbQ2HBzQ
	XcEntC10n6VzjyrrPn3PgDskXMIY/SBTsQG1nnaMlaXVfoQnjVxvOgMR
X-Gm-Gg: AZFdTZdY4p+S/72M8q65pyyiyxGPAjHhc+S6y/tibJSSCXV4mnhOhnW3MYvcm3GYle9
	b4qmm/wS+/QugUvhTu785hRNoE9sO1K2HV4B1DlRrC2NzsVyFpp65Fp0nlpHdpKkn4+/7xgNM4a
	hoStdQmMVh/nPgbg5DWq5Dl6o7b1SVZXx7+Ap7h25dFNY8bXRcnYZ3GJ/FogxU+xwvvuxL5D78I
	LvNjRL8syedVxOCYaN44P3I6Wd1RAdLBBWgIQjevRG8+sBlc1/mwMIVH9wrMJW4Eihwud3mimGK
	9ab0zuIVLjW1s3a8erGH7z6zKtMZaJbg4vVbgO1rgNVQ3dioULB4y6COqFHWtLeQuFxyfunOEhZ
	kWeJRB6atojWOm9Oi4PI5NmTqwBSZXsTmJSYL8FAi7l1TF+Z+HWx0AgQwd3GpJQEWwz4VSbXuwt
	bf8kejfMJOlU6MTuTiaGdYqEHFXc1CnhOYmQFy93hFtMbhIFrfxshdK/PA2WhkKTSuXNFbiqS97
	YOtdglF8daah7AATYsZkZKeZeOYLpRCgVbyjuPm1SAuVUe6KFhAf3tKoZYERQQ5uPvexUuKoqwy
	4iGMwFaEpZPVOxM4zm+DrX4pOKhA1+N+/Mrw/RuBn2W7vb0itkFluLObKhVP61saQAhavhd1gT6
	CnYkU6YPVLsNY
X-Received: by 2002:a17:90b:2791:b0:3b0:9984:18c6 with SMTP id 98e67ed59e1d1-3b6112abd2amr10486490a91.3.1796623414566;
        Sun, 06 Dec 2026 22:03:34 -0800 (PST)
Received: from chenyou.. ([140.116.78.205])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65000sm20454218a91.11.2026.12.06.22.03.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:03:33 -0800 (PST)
From: Chen-Yu Yeh <chenyou910331@gmail.com>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: inochiama@gmail.com,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sophgo@lists.linux.dev,
	Chen-Yu Yeh <chenyou910331@gmail.com>
Subject: [PATCH v2] usb: dwc2: Skip HCD PHY setup when a role switch is used
Date: Mon,  7 Dec 2026 14:03:20 +0800
Message-ID: <20261207060320.56248-1-chenyou910331@gmail.com>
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

When a USB role switch is registered, dwc2_drd_init() sets the PHY mode
according to the default role. Later in probe, dwc2_hcd_init() calls
usb_add_hcd(), which sets the same PHY to host mode unconditionally.
This overrides the role chosen at boot.

With role-switch-default-mode = "peripheral", the controller is forced
into device mode while the PHY is left in host mode, so the gadget is
never enumerated by the remote host:

  phy phy-3000000.syscon:phy@48.0: set mode 6    <- dwc2_drd_init()
  phy phy-3000000.syscon:phy@48.0: set mode 5    <- usb_add_hcd()
  phy phy-3000000.syscon:phy@48.0: set mode 1    <- usb_add_hcd()

Set skip_phy_initialization when a role switch is registered and dwc2
has a generic PHY of its own, so that the DRD code is the only place
that sets the PHY mode. dwc2_lowlevel_hw_enable() has already
initialized and powered on that PHY earlier in probe. The chipidea
driver does the same when it manages the PHY itself.

This relies on "usb: dwc2: drd: Sync the generic PHY mode with role
requests", which makes the DRD code call phy_set_mode(). Without that
change, nothing would set the PHY mode any more.

Tested on a Milk-V Duo 256M (SG2002). The register below is the PHY
control register at 0x03000048, where 0x3c0 forces device mode and 0x142
forces host mode with VBUS on.

With role-switch-default-mode = "peripheral", connected to a PC:

  - Before: "set mode" 6, 5, 1 and register 0x142 after boot. The PC did
    not see the gadget until the role was switched to host and back to
    device through sysfs.
  - After: only "set mode" 6 and register 0x3c0. The PC enumerated the
    gadget (0525:a4a2) at boot, at high speed. In three rounds of
    switching to host and back to device, the register followed the role
    and the gadget was configured again each time.

With this change and a hub with a USB stick attached:

  - role-switch-default-mode = "host": only "set mode" 1 and register
    0x142. Both devices enumerated at high speed at boot, and they were
    enumerated again after each of two rounds of switching to device and
    back to host.
  - dr_mode = "host" without a role switch: still "set mode" 5, 1 and
    register 0x142, so the HCD core sets up the PHY as before. Both
    devices enumerated at high speed.

Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
---

Notes:
    This applies on top of Inochi's "[PATCH v2 0/3] usb: dwc2: Add USB DRD
    support on CV1800 Series SoC" [1], which is not merged yet. Greg, please
    do not apply it before that series.
    
    Thinh, Inochi asked for a check by someone who knows dwc2 [2], since
    this changes who controls the PHY. With the flag set, the HCD core no
    longer initializes, powers, suspends or calibrates the PHY, and dwc2
    alone does it. Do you see a case where dwc2 depends on the HCD core for
    that?
    
    The in-tree boards I found that use dwc2 with usb-role-switch, besides
    the Sophgo ones, are stm32mp135f-dk, stm32mp15xx-dkx and
    stm32mp153c-lxa-fairytux2. Their PHY driver, phy-stm32-usbphyc, has no
    .set_mode and no .calibrate. I do not have these boards, and I have not
    tested system suspend.
    
    My mails on v1 spoke of a future v2 of Inochi's series. That was my
    mistake, v2 had already been posted, with the is_host check fixed.
    
    Changes in v2:
    - Only skip when dwc2 has a generic PHY (hsotg->phy).
    - State the dependency on Inochi's series in the commit message.
    - Move Signed-off-by above the "---" line.
    - Rebase on usb-next plus v2 of Inochi's series, and test again.
    
    v1: https://lore.kernel.org/all/20261130144132.619573-1-chenyou910331@gmail.com/
    
    [1] https://lore.kernel.org/all/20261111055628.183891-1-inochiama@gmail.com/
    [2] https://lore.kernel.org/all/aw5r2RUIMrAfGTo9@inochi.infowork/

 drivers/usb/dwc2/hcd.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
index b2ad1313dbc7..805d8338c8e6 100644
--- a/drivers/usb/dwc2/hcd.c
+++ b/drivers/usb/dwc2/hcd.c
@@ -5334,6 +5334,16 @@ int dwc2_hcd_init(struct dwc2_hsotg *hsotg)
 	if (!IS_ERR_OR_NULL(hsotg->uphy))
 		otg_set_host(hsotg->uphy->otg, &hcd->self);
 
+	/*
+	 * With a role switch, the PHY mode is set by the dwc2 DRD code
+	 * according to the role. Without this flag, usb_add_hcd() would
+	 * set the PHY to host mode and override the role chosen at boot.
+	 * Skipping is safe because dwc2_lowlevel_hw_enable() already
+	 * initializes and powers on the PHY.
+	 */
+	if (hsotg->role_sw && hsotg->phy)
+		hcd->skip_phy_initialization = 1;
+
 	/*
 	 * Finish generic HCD initialization and start the HCD. This function
 	 * allocates the DMA buffer pool, registers the USB bus, requests the

base-commit: 9357829ac604c28510b71b154cb6630af81226ff
prerequisite-patch-id: 6bab4be78d6dbda3f88f103c853ba1f57ae2b1db
prerequisite-patch-id: 1d67aff0f127cd00f4dd9860be35c09380f848dd
prerequisite-patch-id: 8b1a018657023c38502c0d303100176f21318517
-- 
2.43.0

