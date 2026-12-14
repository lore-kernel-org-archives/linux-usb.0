Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227560;
	b=SZQsajXloHmaH3kGJ/wcBY5AVcFihFLWSJjKhpJxR53B4O1u5JcdmI6WQeJe2+Es71lE
	 1LBf1mgvnzYY8EPV5U1leTxrfL0y0h0E2M9+42VuxUJ3NRRdSg4ugKOiqGoKqJE9/QcCd
	 IyPIWVb0rbMfoeUNDQJDtYrLn/n/T/JQ59d+4Jv9Cqxxq/zR9cwJrPY+maMVsNep3swN2
	 Lwz9ttUCk1yNzPTkNKJauP3BQncSMutFX8GOCIG+dEdwdg/8ILB7P46rFqbdz0pWhK+vx
	 zsIxLCHc3OtE4JMhyGvSFoq3m06h384oTvAkMZigWMZWv/r07gWj/uWvi0+NqEYMkVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227560;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=phW+ny9LSJMFMvOSryAROP0dEn0IY4eMuTdnjTBB9oA=;
	b=x3awEstvveJ3KaHodntULlwVYMH1IdblSk9NIpqoTvtNjbfK4/fvtHMXN7/pZOH9gpx6
	 F6zvzuIR/drgI6mkTvvNKcMTv2GGGYUQzmOzaez+TfWY5m5gv/2WfaMgmPhJYLFaNEmib
	 0HtSbnO6oantno1byqE90AzNflAWwaMliruHWzFQOIKyuPDlYGHRFyaWBvGu2BBsILm1O
	 uixRj13uAcGe9IYBp2HfybyN7GTGK+4Ou27G6l8dc1GS/tphIw7kmeaQCAbHwS34qHhkR
	 x0rqWNTVBMvaBAjD9FXBh5ULocrH6HWDYN/lea9KYTImOe/9LoUsOdokbyx4TqAKyiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DK2rA3Aw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AACB606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 05:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DK2rA3Aw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11E451F00936;
	Mon, 14 Dec 2026 05:52:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797227560;
	bh=phW+ny9LSJMFMvOSryAROP0dEn0IY4eMuTdnjTBB9oA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DK2rA3Aw+xNi1LrspiHkjQSieUvcx0Yz43b2fO/nBMHZjDVaAbyoUO6PSjiFTuNiR
	 MUeylml+sIi4s2wMI1dPZMVPOyhCYkgXynKuGRu/sNw3q84ad++6TaU2+raoGITRWF
	 Kn0UopsFWVmLvC+KlTVTHFd4dqILl0Z9b8KaJoO//476oZbZpx+SQGCT5fCIqmm98J
	 AW7HtRynTYSG40/QbhEV+T16RuYtYq0pGQ+4rrGg3qRqJES6XVRXtMTg+tGJqJB/D/
	 wfQnKAb80L6FjOIBtpuM8PnCaq0DkylEmHVKMXgc4ABVm1YrGRXpjnnPDW/SFOIKWb
	 XV4TGZqCgzmXw==
Message-ID: <sashiko-outbox-267864@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: quirks: add USB_QUIRK_DISCONNECT_SUSPEND for
 YSPRINGTECH mouse
Reply-To: sashiko-reviews@lists.linux.dev
To: "T Saha" <tsaha231003@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214054837.25070-1-tsaha231003@gmail.com>
References: <CANywZH2Rixcpj_42MNGjo_QvwOZRXfoT=g2xKQSJ7TsVDzYwqQ@mail.gmail.com>
 <20261214054837.25070-1-tsaha231003@gmail.com>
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
Date: Mon, 14 Dec 2026 05:52:39 +0000

> The YSPRINGTECH USB OPTICAL MOUSE (10c4:0005) causes the AMD 400-series
> PTXH xHCI controller (1022:43d5) to abort S3 suspend with -EBUSY (-16)
> when ACPI wakeup is enabled on the controller.
>=20
> Adding USB_QUIRK_DISCONNECT_SUSPEND resolves the suspend failure and
> allows the device to re-enumerate cleanly on resume.
>=20
> Cc: stable@vger.kernel.org
> Signed-off-by: T Saha <tsaha231003@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214054837.2507=
0-1-tsaha231003@gmail.com?part=3D1
