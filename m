Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743545;
	b=YaDuW22YABhdQMrGnYS68Han9hFJdleQHk757q8+eL1mfc0eyxJ+0DYIu4yqGDwM6jaF
	 TDvPORaPUGBQDC+ELjwxTMKWh8/+oXQK6QJrY+ZfzdIbKZX20jqslnuVoAC5RRXANZOn6
	 FqiK6+uc3sDXSLFlxSMaZZ6aljrTZ0ejMqaAUl83h09aHE76bFOhD6Y6Nhxk+zA51bsqx
	 A5XEwnr3dFjiCpRykSKEBLEwT3rIhujwhL1Bk+FNwJE0daLpTo2opqo+/E3bNVbK7Grzo
	 nlL8ZQQx83Ggz4jZiNc+GpM1M4/GeJoPimm9BTbkjVAT36b89Oq59wWhiE5xA6Plqcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743545;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7liqAQxQODAwnerv8w8C0Y6ImyP2Rw6SLbyN8GDd69s=;
	b=EYa0fdBuv3LpW74TbXmJVXYC9h8etwBZ/AWKcM3SzggOPlaevKi62Nr+6WPxGsX9opV2
	 PDxvmjgED3XxlS2/r6aWV7tLUsf8U1ojPBwzQ+2TTWHFaWmN6jl55u5PVwXeY4+in2AeZ
	 kge/aiUl9Qvdim4SMGGP6qorOAlXCQDAZ8/bP9LywH/A42Xn5Uq+0d2xKb8m3ro6/3Fpy
	 RMXeOTqcLvlmueAmtahW3faoQduKVfUYsFL/ASFl3pM1lhSYRNSxnf2RpMZSS12f/uCx8
	 M8z7BeBp7uOWbZzZIpHwzEZHLRCCcVWAh/lRyK7T+gJO5YF7D9o2VCDZ/coqoHN57CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMU8egiC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01AFC606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 15:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMU8egiC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 752901F00A06;
	Tue,  8 Dec 2026 15:25:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743544;
	bh=7liqAQxQODAwnerv8w8C0Y6ImyP2Rw6SLbyN8GDd69s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lMU8egiCs0qZE5dq9s5TX518oHlEB7qLJPreVuB5KkKIgu4M8YR/uIczpAJZ43n0Y
	 PtEp2ZGAbqXm4/wosPrsP9NPQ/biOa1WyOwXkI8VcpcxMcFamz/ipMvOQEIL2V4tYP
	 dLVo4uolGMAge4KyLUKFpfItoyOsOUrAu/+PTK/bZ1++QZRrDyq5eBtMIZ0H6WfabT
	 65kL+ZSzf5ebWAns62fnUJiSi+V4lEEKKO27J+MLxpkW1FUyH7RlNv94H1Q80Mrp2W
	 1o9R6/xImhR2yhwgUfKycgsARc/tNTEGLL8pioEqE+GDDQ7A+Wm4iaaYomYryDs2QA
	 Pg8zxmqxqhx2w==
Message-ID: <sashiko-outbox-256888@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/11] usb: Add support for Tegra238 and device
 support for Tegra264
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jon Hunter" <jonathanh@nvidia.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208-tegra-usb-v3-0-64bea49895d1@nvidia.com>
References: <20261208-tegra-usb-v3-0-64bea49895d1@nvidia.com>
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
Date: Tue, 08 Dec 2026 15:25:44 +0000

Sashiko has finished reviewing this 11-patch series:

- Patches 3, 4, 6, 7, and 9-11: no issues found.
- Patch 1 ("dt-bindings: usb: tegra234-xusb: Add required proper..."): 1
  potential issue (1 Low)
- Patch 2 ("dt-bindings: usb: Add Tegra238 XUSB host controller..."): 1
  potential issue (1 Low)
- Patch 5 ("usb: xhci: tegra: Add support for Tegra238"): 1 potential
  issue (1 High)
- Patch 8 ("usb: gadget: tegra-xudc: Add support for Tegra238"): 2
  potential issues (1 High, 1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 2, 5,
and 8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-tegra-usb-=
v3-0-64bea49895d1@nvidia.com
