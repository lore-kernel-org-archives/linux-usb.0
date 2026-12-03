Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269343;
	b=cujU7efys1S33Zn+dRo5xfyTJKRfvQV+R82Y2XHZBFj0iU1tmQT/VI6TBX50k69RtR43
	 EvPq/eE0h5q6rCTGGMtGNcWEPDPBPhgrsOHg3z1vRSBQAwMQ92oyiGJO0XvFuBG+94hSI
	 8h9j3FsB+gft5ANV4pAE37w/DofA10I0ZXz6gLvdVFj1zfAWD6Gqi956y6XFmdv/tpAIF
	 oCBoHRfm9+JHejjX6J6RMr+6cQdfnmr+DnqPtyG6KDD6zp+BI9Nu74eVedGdxi/WmswQb
	 yUM8hUXsRNCVmGu+hYQ+HA2QCqKrxOrPHsLCITJBqXCqRQ44dYS9TMCSN8+OIW1N7Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269343;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=TBzGGZ5TTE312wTmp6dS22pMQDUOX+QCC/l1P4TKuB4=;
	b=dQVfDX9OWUhlbNmJ8yjY6+CJql/S6KzodRoN8A9qKETfz7jdOMq1lU0GlNhC7V/KdTdw
	 liZmjFC7tt3zWemokxYfjXOJLSNdlH3oihAK6ys4gQTCwXMCCSTLeS5e9uhMeLd/YMGvv
	 +C7vKFrZ3yzG1rgODBTOQuyAIGjjxlOQn5qiofuiLPNzanZGFrSo4/YiLonqntJOiRc1c
	 B4FM7nrnKC6NRSA2ILOEfhM1KAphKKRpu4hpQ661Pe+8g2NpjblJjogEV7n64jjuXKOgD
	 dsBYvWhEfHTz7J5GRsLy22t+yW0yFdeLFqAZQgxmxlwlWnMRvtxBp8+UOxGCiEd3k1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9MvuXIq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64578606A322
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 03:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9MvuXIq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB5EC1F000C1;
	Thu,  3 Dec 2026 03:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269343;
	bh=TBzGGZ5TTE312wTmp6dS22pMQDUOX+QCC/l1P4TKuB4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h9MvuXIq57V9SGmiLhouA07IRNSIBCUwcOs7UcFsuN2qnqwxO9MgqyJWiPMh2K8/D
	 sWhaSsSVqOLFl59jocQxD2SigEe3eX1N3oUtmOIcxZmu9uYdK5z/6AW9S0xmAdR0sR
	 I8NvAsDlEz3z4A6ABalyXvkkebAZg5NdocnM+NK61e1Hs8ruY+Wzs2tVCSlOPSBkA/
	 khh8zni+27tObNqjQmfw25hA4A4lgr9BHgpAjvZNvKqkPfifuYWQMYt81ndY/Svs8r
	 HVK7maBQyrU+3Vg8nfyIkA2SiCGWk3YlBajuDJ7UEmnRrolGqSW7alWZzvRA1r5zZy
	 vtOoJVeynCrtw==
Message-ID: <sashiko-outbox-247105@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: appledisplay: validate interrupt report length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengpeng Hou" <pengpeng@iscas.ac.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261203033948.60708-1-pengpeng@iscas.ac.cn>
References: <20261203033948.60708-1-pengpeng@iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 03:42:22 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> A successful interrupt completion does not guarantee that both bytes of
> the report were transferred. Resubmit a short URB without interpreting
> the buffer as a button event.
>=20
> Fixes: 069e8a65cd79 ("[PATCH] Driver for Apple Cinema Display")
> Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203033948.6070=
8-1-pengpeng@iscas.ac.cn?part=3D1
