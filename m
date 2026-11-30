Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033901;
	b=wvGs629tsZkrwa6E1wNkRc2j9wu+uOp0VqHn6KV9WUOJY4/0j/Ux4aYoFpIDROm6gG4m
	 2tRlHUEfslOweHuqFhMQeTVr7ZgM+AqcWC+O5bO99hXlMqiyLxscLBBDWOU1O57T9YKFZ
	 SAb7gFOF3LS8pnUL0CFmYcjrXR2WzotW4XJR1Io0QFa9Yuf8pZUTvmL2/Ls9KqAcTFimx
	 pWoYTdYmJeSbOVrEmnu8S3xOEclHBEfCW05xPguc6AEVnF+QZNTBIkAWVmFoqQM1Ob2cM
	 SZGMnQ1A2PRvmgY/Bdgw8Zq1XpzYjk25aLqCHSrsiUz2FWMUXdGjOXSpSIouOC0AycA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033901;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=msiNJVmnfSPEn42EtQSlGzMiAo/vdk5qkfR6VmW7qG8=;
	b=Hf/xZf3tL4m5PWhNJb9LALzpbmSfPLyx3UMCXqYcLaZF5d7wSem34hefz8P0ATg0+jpG
	 eHiAFDGUcjCcSoRsJfYbbiSbb7/gXzaCJtzv/L9jiYwogXiYM+JaArrbp84cx1ieoOZz+
	 DYKtkfjNemswUxBqfuN/Cnb3R1af3BYwZqU35ESrXpHuzJZMQpAOSxGSokc2Bh+Uki4+T
	 OvI9XmRlJ6vcAIDBr8oqooYMog2oA1x3rbXS5k3ke4HXkeD6htogatwyDV31+Lfb7P9PC
	 4HXJn4dhFgTxUcazrcYZ36LFXWqMTLi5rSKVIZkfTiFKlZc5OMEEPk2CyWCWDB3PNeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNIWhBXx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D789606A333
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 10:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNIWhBXx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE2761F00896;
	Mon, 30 Nov 2026 10:18:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796033901;
	bh=msiNJVmnfSPEn42EtQSlGzMiAo/vdk5qkfR6VmW7qG8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aNIWhBXx1W4uSpAh653RqDXWN++3wg9cIH/GmRzS7ZdflVusXIUhDlxV43q95CsyP
	 4h5FldlKR4PiLtXc45RzeFXmTIyP7EotGuW/XF6t3QOCM+GiaZzSm21Oyb3zS2dhjv
	 wH1HbUkYsCCX287OOuK8Ed0HnkBXvd7aP/QBUQl3XwtQqAW9VFrD1RIvlbkdJmwSQq
	 vksRfil/U2KC2P9Gt4kF8KTV4Hluvfag+m1dhGvxHy+4MXgKK0tS/GoM1yGBoq3TUf
	 fmhug5qWblXj24XYkrnAa10KgsMDbHwDa6+gcNmoCD+2E5kkmsK8N39HdqRPaVrnFC
	 frDlE+1rWtMug==
Message-ID: <sashiko-outbox-240843@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/6] Axiado AX3000 and AX3005 USB Device Controller
 (UDC)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petar Stepanovic" <pstepanovic@axiado.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261130-axiado-ax3000-usb-device-controller-v7-0-f240b1418955@axiado.com>
References: <20261130-axiado-ax3000-usb-device-controller-v7-0-f240b1418955@axiado.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 10:18:20 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 6-patch series:

- Patches 1-3 and 5: no issues found.
- Patch 4 ("usb: gadget: udc: crg: Add endpoint 0 handling"): 1
  potential issue (1 Medium)
- Patch 6 ("usb: gadget: udc: crg: Add core driver and build int..."): 4
  potential issues (4 Medium)

Detailed reviews have been sent as separate replies to patches 4 and 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-axiado-ax3=
000-usb-device-controller-v7-0-f240b1418955@axiado.com
