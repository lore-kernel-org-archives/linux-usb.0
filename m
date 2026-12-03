Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259892;
	b=T3WGFE5Ag0R7JkOSi5N99me5pyBJ95wV1bhUHv6v6RwdAMOZ95L9vnMgwTv7ncIlg2jr
	 owWgTydWxmkkzLRKS2loKTa0RQ6iEAWX/gFUJTkmHjlg8tU9jHBqTOhRxBw/2PMMZuc+t
	 n34+d/nTy4jXubEZ96Jz00j6H9fudQ4VDxC4wn13U5fRPEPns/CUU+UB0yBIm5LGU45dy
	 46XHmlK/Wfg7wxypUj+RTlqqbMjqtbQRnNdt2DsLSvSpa4RA27fBNWmzzpaxnKdExplSh
	 YV4wQwy5aU8aYLOHYTYZsY2uD0aRFtwPDB+2LsqEzYdro57GGdOzQwuJjrX8gw+k4VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259892;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nTA9z2iwLcM502d284GVs2WnMnw4AL+x98dV+WngcCE=;
	b=THjSo5C5sSjIZbCXZgMvUgtlBqHDchaiGXO4JvaRsSk9ib1zFKV56hDmknGrMXb4KSYS
	 1R+JO3dxoSTxNMOPz24wF0e3c5FWiQ9vW/p9bwqB0/xqlT8tmAjiQCxQCzYsuzSg8dhIO
	 3T96ES7uUqKemXyA3pbXdUUYgSTVDmzaviMT6dTZvu/eofWpxHCiZjkG4GOzYbEftcNA6
	 pNyIS8SVm2AW60USMXXxgzc4qhOXBJywWO1jCW/vK+GzZBD9ziNM9+F22nwg+x7LovdXk
	 578xTc1lpMCOzrTjdM8t8gh7E8lPQVlwO8AFOC9p07y/R/zd0s0yLnPki+DrvzIXzsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=blNoMZeh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700C0606A32C
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 01:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=blNoMZeh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00F641F000C1;
	Thu,  3 Dec 2026 01:04:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796259892;
	bh=nTA9z2iwLcM502d284GVs2WnMnw4AL+x98dV+WngcCE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=blNoMZehDpHwPmGL0CZdfO23/2wKAVlVHvBLnr+pg1ji7QD0OrW+xMIW/Az9hcETO
	 V9hf+Oq89zudQMAOGKo4HvGDfYr0ZTp2PwJ0g3jq5PgCyxmXfYuQ2Zm0aqSPR4bJwt
	 OyPq34QJ4FgkP1c3ivxqDJxNvYayv5J7hRmvo7W9zaTN8ZAW90jQbmIU6f+mj11u2w
	 CR4E4IyKUhdWqGuMMoEvb4xybc+6rImdDD5pTwqA5NtwX8yRsLgq94lSN/L71QiX9j
	 p5aPou2k9ncQ2f59BHYTcWp31dB5RbKdIU5G101tnMh5tgJ316AeVRQo3w3NYkQV6y
	 vt6xWtQUHKBeA==
Message-ID: <sashiko-outbox-246886@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/3] usb: core: Fix three use-after-free windows in
 the USB anchor protocol
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179625891568.5518.7782041808979544421@kylinos.cn>
References: <179625891568.5518.7782041808979544421@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 01:04:51 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179625891568.5518.7=
782041808979544421@kylinos.cn
