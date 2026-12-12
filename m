Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058015;
	b=UxGvvYHnyzd5aqxgd5PpLU00IdFPhySfK3sX62fbWnBqTYiYZaAe7c2NpYCG0n0/+DJj
	 khRszCdmc9c/9OY4eZ2IrQjft3GwiJTJCs4KYPhe+tcAepW/uP/kyrBbk5QfTsZxbPLK5
	 SClNzbKfNLHiP3EtTShWWqqZRsHcPCWVP6Lcx7yKg9oWP+SbTfeasgdlFKTEbvmmKZaqh
	 NoHXNquPjps5akT5dgqrduK9hf2obm7DpWLTkw+8BmzwiNqfDzZFSds81uXbukaEOxrIV
	 ZwbDVQt0whgcMPH0C8bUH3PVhxkmlvLP+3Ka4mQWDWNd58YkbbZ9E7gQDLJWhfeFeZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058015;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/sEczPf15p6Z/ZNedHhhdVA8voZz2MMkz/2Ru1F4Yvs=;
	b=aD1ZAWy7Y56CERPq59/jbItusHgDyEgKHTZ6HFZFaPJomSMw+cdTIpZ0Q87lNPiVlNgT
	 yoAgVlI9N6mHhyEVCiWJH3bDBIbV2PcVMOPxqAtakhPHo8oJTBXZ/z/HDuol5LmT6NQNl
	 4IhWkbp7NdRMP4zX3GrkP6gT2IsYR8mRzr7YDr01cNSZ9f8Q7Xoi92HE8lIFTWEh+JI/v
	 OGrmPdapHebmmQFH2lGE41iDzX8htYPM+SihQ1ciHWDpB1iWIF7Wx/39KqIQfzsg+glB4
	 naoDagKkhzmpo2iCSWbkShuNCRfD1WHNqzvxp1KwCIrHO58JE01HAX7aP1l3bA4gS8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+ah4ipZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85688606A327
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 06:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+ah4ipZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EB4F1F00936;
	Sat, 12 Dec 2026 06:46:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797058015;
	bh=/sEczPf15p6Z/ZNedHhhdVA8voZz2MMkz/2Ru1F4Yvs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A+ah4ipZQEcEy48GN1UOwL1BF3GuLtrxAn9a4YhkCbxgh96xLY8+6W8RDzmPumO4c
	 Pb9CJOjn0NM9M5ngEAwClf/CgUByBV9QvxstNPAgn9rW4nUiBO3BaOMRzquREK9lrW
	 2vxL9sTHjtZoOgLitqQ9N1CxyRpUgVm2J4eb/DFiFec36L8gPoZSg49M2aJGPqvdGG
	 kUCJy1hQl6bss6HUGSdrhrTtsGe/zahi4Jax1YpJHZcUaAnYx+lDe/ZPd/lVvdRAtW
	 /eHyIMHq7UINUQYn1HTuwbWVJFnazm0zC5VsnTm02clOyy/Fil9kZK2MyP0vBJK3p7
	 Q1X4wFk/Uim/A==
Message-ID: <sashiko-outbox-265136@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] usbip: vhci: fix request lifetime races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shirong Zhao" <shxzhaosr@163.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212062930.36-1-shxzhaosr@163.com>
References: <20261212062930.36-1-shxzhaosr@163.com>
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
Date: Sat, 12 Dec 2026 06:46:54 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("usbip: vhci: give back unsent URBs locally on unlink"): 1
  potential issue (1 High)
- Patch 3 ("usbip: vhci: fix use-after-free on early completion"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212062930.36-1=
-shxzhaosr@163.com
