Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797077530;
	b=N3k3eBJe60qZ0aqdek+38GxEDTdWtgy0GlsJM/Q28CxA3zFSCH1Z0fKaXGWkOMvGILON
	 MkE/NXdYxXiNu627s1I+SeKP4CGV/Cgm5vn2uffQ8MhvXG0RGFWYtQr/E4yEu7JpEdBLX
	 sUOXF48NM1pC3sHkfOnOG/DVVr79FKTYnCJKbCtZ2YcXG1St807LnCJdyFiSk+FtKSFg9
	 OOf0LNNpEp5k8Z0nPZUByI6LUNuzP2Y7a6dRqfPIyA/krl9go4rxusl5r94A6d4AEpfpf
	 xcotjyBSsEEkIVn96ME5iuOf/T6mhCjxFtDqIsjE5QyS+dK9I1OV+YHCnqEHHtT84gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797077530;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CQ/kYSZ3x9DkHinwHXBX1q6OP37x6Wb5vtY2u816HuA=;
	b=O92X9khrrtOTgF+aeKD9T9WPPbaiD9MbAMsFPrGIv8lgurBlRpexCXh0wG3wMRe8ZoLa
	 rmOs5Ia86oxLYFl6ZzRem16FGZG3K17M8RoZe4ztlJn279SK4m9QJiJfYqbBpixZx8Sy5
	 4cgmDFJlw0tgV/kSBlmkAk+VsONdm2oPqOd5qExsOVF2pwZtcw9lJomJHBNAG238AXWIE
	 qonetwJAolI9ben/kpxrSlHSjZZzm7Le+WQNoJUH+57QI9BXIyk+Pl/Nj2tH0eD1bHWQ9
	 xo3yf+gIyT1oDn8naFuLZGBruIhr2ARKQUA7giweS/RstkIShbEIBUX8Vi+5lrkYxvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNYq06pg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90473606A325
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 12:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNYq06pg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 212381F00936;
	Sat, 12 Dec 2026 12:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797077530;
	bh=CQ/kYSZ3x9DkHinwHXBX1q6OP37x6Wb5vtY2u816HuA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mNYq06pgPJgVan9uEE/l7uh3y0LgwoZnvYu8sbRCBP7YbNlrZrp60zvNP5iJFL6ED
	 6pi7zqtr5MCgJteTZ/EpCNDw72cw+fBxWsgHPI+zbkER836AT+9caZCTmPYRWCeyJr
	 Ri2byE/m2f3Rn+/uwe+NECRDsO+S1LQykCiN5pCVMgrmfZGMtkAMfxL/m4fNnafeQN
	 wAHvqKSRJcII2SUKy18g9HALC7O9LiGpPD4TsZRGijwEdNgY8PI+4rowEDuWpXly6C
	 1JF5PaiwVfPGHfg6jGHDrV59fbmxuMuQqhpV2ehkfRuGslTWBZOLHzGfmajVCYXLqq
	 GzyK4gm6OBu/w==
Message-ID: <sashiko-outbox-265513@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/9] Add USB support for the Amlogic T7
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 12:12:09 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1, 3, and 6-8: no issues found.
- Patch 2 ("phy: amlogic: phy-meson-g12a-usb2: add T7 support"): 1
  potential issue (1 Low)
- Patch 4 ("usb: host: xhci-plat: add Amlogic T7 support"): 2 potential
  issues (2 Medium)
- Patch 5 ("arm64: dts: amlogic: t7: add the USB controllers"): 1
  potential issue (1 Medium)
- Patch 9 ("arm64: dts: amlogic: t7: add the USB3 PHY"): 1 potential
  issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2, 4, 5,
and 9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212103055.1708=
62-1-tanure@linux.com
