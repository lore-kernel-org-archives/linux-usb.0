Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593809;
	b=1ZeYr0Gbv5otFhmBLEjWVUGF9bnDRsC0gK4ybhQ5B/JekZPxE4HUIpSGE1HtNPkzBizP
	 XmFk2SCuFDxDGPZ2Qv1pxVg19trD3wtV5RE1rNEQZVY1qg47t4t/ZI0+Ci8MHhsWlESYH
	 iWF6iye/9O1Rot/1BE3nhU/xoPVG7kCg2xowSyTqc+9IzNTiwNiEC7EKqd5vsQlTQQPPt
	 +g9S/NGlHnMw3hp4j2auc3d37/9gOTOsY2PTQjj45/1nwQ0V2/mCq68+LxkLPpCwP5tiz
	 GzUI9TH6uisSK0f3Al3TyaQT+ahCnCDMFuX09p5kfhegA/jpEWHPYLXuBL9PIoX7EdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593809;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9Hdp2cne+A3Tnf2n0bre/upAE5puR+mKC1Up0dXmSgk=;
	b=ICFrc0iTyBeP7/ArZ+RtaEU4g/Za3MRuV8sc8ETAcdp5T7y3BXSnIx5YQBmWj0ertKXY
	 Y/gFIJkS5jFW/jBLg8mCzmwqGFM9781cZ0IH+QW+1aXFAKU4r2Mkr6MmAd6kM8QCURmvn
	 6JcQw6H6gxXZ8xI30fLNZCGBoRsRfFqf63n5j5FLvId9DPFA+osvXT+ILKzuudZpyPkSf
	 tpUGcz0xkcxw3dW3gF5ZBGzSWfTJpoxr204MVaP+CBmBgHa2Mqvvg3ZufxeUFhCnTPQqs
	 8Lhgz0Qd+ZGiYNEp/PrNxe696bwlWN2SVbWBqTPP0C0dhs57eroW7aG56PHLtnDHTLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJVxBS6b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9845F606A32E
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 11:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJVxBS6b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 308E01F000D9;
	Fri, 18 Dec 2026 11:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593809;
	bh=9Hdp2cne+A3Tnf2n0bre/upAE5puR+mKC1Up0dXmSgk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kJVxBS6bF4PbTiENPZF3R5tEcJeaJJpRxqyhhqgoN6v8sJ3QbUcsy15uo7UNtcb9X
	 7jChV/MCxVKtsYVaPVOJ++tdOedrwuI5IGQQRcT+QfDDUdy1dIFpx6+51Pb4dQqsy0
	 iOxs389+aHfIxjhiZf4HGtYmIUppWYqR6LQ/mpO0BNPm32ILsyuXyhvgCQJofBcSw+
	 uK+m2/TWLVmmN61HUJ2mAi+hWhatqHZ1RKBBBKHp0eWCypIu5b/wrtU+YmM/QUNulJ
	 k4+ChP4B0408n21Lewq/4gnqtPqutzOuLu71Si0pZujHvr7NTWKTfronW20IARrdBx
	 kqiJaBtYfuDvw==
Message-ID: <sashiko-outbox-277457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 00/14] usb: dwc2: fix low power issues found on
 stm32mp1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-dwc2-low-power-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com>
References: <20261218-dwc2-low-power-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com>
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
Date: Fri, 18 Dec 2026 11:36:48 +0000

Sashiko has finished reviewing this 14-patch series:

- Patches 1, 4, 6, 7, and 14: no issues found.
- Patch 2 ("usb: dwc2: hcd: don't disable external vbus in syste..."): 1
  potential issue (1 Medium)
- Patch 3 ("usb: dwc2: hcd: fix possible successive vbus supply..."): 1
  potential issue (1 Medium)
- Patch 5 ("usb: dwc2: fix a possible interrupt storm on stm32mp1"): 1
  potential issue (1 Medium)
- Patch 8 ("usb: dwc2: fix resume with retained internal power-down"): 3
  potential issues (3 Medium)
- Patch 9 ("usb: dwc2: keep legacy USB PHY suspend calls balanced"): 2
  potential issues (2 Medium)
- Patch 10 ("usb: dwc2: fix recovery after PM domain off"): 6 potential
  issues (5 Medium, 1 Low)
- Patch 11 ("usb: dwc2: clean up old role on mode change during s..."):
  3 potential issues (3 Medium)
- Patch 12 ("usb: dwc2: restore peripheral mode on low-level enable"): 1
  potential issue (1 Medium)
- Patch 13 ("usb: dwc2: platform: fix stm32mp15 detection logic p..."):
  6 potential issues (1 High, 4 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2, 3, 5,
and 8-13.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dwc2-low-p=
ower-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com
