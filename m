Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760571;
	b=tp7sY54p5gCWLba+L7HZRHEir0G/Kni4CW+wo5wciBoOEe8pyNxUEmnihyctH0UVORfo
	 FFQF9g/7E+ZTUSt8eD6oEejgZYZ+g1Wts3xgs90ZMxCSeX00o/ByOa60DAHiS9gZEIJpe
	 lYSgO8jf32g2J00F1EqmBkzEBrygxKGhm1ueRTpGEY+viADOjg/XUuBznkzENPt06f1Ke
	 njzeJ8x3KqXJvKrjZNUWxYiU5I6EXR+nD948RsrRsPJDmiXbmfHGOdNnUhpuYZ6EOv3W+
	 PztZvylBlLkXzKAkK+2WRYGXJytm/jgEVUwgIG/ybGh45GchPHbFilJ+MSjw+owg6Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760571;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=miW91h8r3A5688CoY+zHE6JDA0hD1RCI3iwEbljoid0=;
	b=nkKC4DZu0DVfPBYQcX0M+b/IQfwMhfmq5Flbf9x8ERVPquhMm6Dz1um4ZfltOjsb4cUK
	 cry/z4ne2YwIwMrptvdniBBg7zGfXuoCMuDJYDrgKz1/1SkRrsWXCOsRn34hQq0l48xSi
	 bAo0eyS4VDxFj6vpAv0SPJJ6bUT4DV06WgBVRmX78YPsLlm+4osZ7VPlDWpYnkvNGS6IF
	 1qulmg2Xbi2H6HBNoXFcLmdluOLK6yjgGlYUm3ToP8sc0Swb2LkTy6OjyeBNOx+5sHdf3
	 BffI0dumLrH1aYk3Et1Ad5cSZClvnNx6j8+YmcZKiTs96921NMyhSC6v0Gly0j9Sj6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=So6kLnU5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFBB6606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 20:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=So6kLnU5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A5E71F0092B;
	Tue,  8 Dec 2026 20:09:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760571;
	bh=miW91h8r3A5688CoY+zHE6JDA0hD1RCI3iwEbljoid0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=So6kLnU58LBlvYZiXZ9sDaIrvUHUEZBCvx87vxxDWwhtp6bzgMBwZ5NDaLaiflBRC
	 2yMi+xpJBdcaS47ucO5BXoboX0JyTLIYz2ps0QsE/xNDSMryyQDbmT6eU8P140VwW2
	 SexjZvCVhz+I8gi3rUBZh8XtxUbJM7TTrHzbbp8SgrFw7NqKTRZg2VlkCkdfUIiIm4
	 63i5+/YZMB7Z98gG5xjjfxoAYcIXi3Be9whBaRD/X0bWaDafLTmbb0EgPHmKRiaC19
	 bbIKos8B+2qTcJqWvlmfMXH9TTkgLKyl85BnWvnnoqD3jcUaH233ubdKfXgB5NLnOM
	 ZR4Cc9UHWclTQ==
Message-ID: <sashiko-outbox-257394@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: dwc3: host: fix props[] overflow to accommodate
 skip-phy-init
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Kurapati" <krishna.kurapati@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209-dwc3-host-index-fix-v1-1-0dbd5b53fd94@oss.qualcomm.com>
References: <20261209-dwc3-host-index-fix-v1-1-0dbd5b53fd94@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 20:09:30 +0000

> props[] is sized for exactly the number of properties dwc3_host_init()
> can populate, leaving no slot for the NULL terminator property_entries_dup
> requires when usb3_lpm_capable, usb2_lpm_disable, and the <=3D3.00a PED q=
uirk
> are all true. While adding skip-phy-init property in [1], the props size
> wasn't incremented. Fix this by increasing the number of property entries
> from 7 to 8.
>=20
> [1]: https://lore.kernel.org/all/20260914-xhci-skip-phy-init-v1-1-9c46b31=
a5a39@oss.qualcomm.com/
>=20
> Fixes: faa15cd73bf1 ("usb: dwc3: qcom: Add support to skip phy management=
 by USB core")
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-dwc3-host-=
index-fix-v1-1-0dbd5b53fd94@oss.qualcomm.com?part=3D1
