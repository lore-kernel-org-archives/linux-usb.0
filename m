Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620028;
	b=QGi1+vWTS8VwM9xitDl86tjIkziEy67Cl0mpXkCZg6qb/lajMfAIxkNJl2LZNca1VsNd
	 RmefnAQkjzWIRD8CAC8PvGv8RPbfmTWSroLw5QKFI/mcLXFhMTMYaS+JHxapffNDNXZlV
	 rTbr0pi3d49Za6UfMEAwstQ2dj+vK1cNKoPlIeo4kwkgTN7m49ggF5z8tIYu7fWTTGj71
	 hIcpx5NvguU+fm1jjWXVxYfCH2xW4z5y+Om0COUy9R7iV0jvSYjR5PKYT1T0mLkr00/Fa
	 EKws7ArVXLTL2S7Y0UZDLSFSZ5LMH4UrI1fxEjE+FfvA0zlhovE75rsgd3NULYtYmzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620028;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j9VR7pKZsC2tHoAfumRk7QRGnsV7IkoB5zXYvfdIepY=;
	b=na4cFBhQBNniXpUjcPrvuPXR5p+l/2z6bvBM+qWiWh/rPQNHHzhrV66GO6IiaWlVBr4s
	 0N3IMp0WpkH6CseJ2c7Fef+LoPxUsgV0obB5/ECMxzEyMUltXNQ1WZrf94rBJRnd7lJr+
	 /NirnfOY5KdvQombckk/HHkSCumaDHK9KzXXROXXqu/vko+06c2SGOgEMmQ0TBXGT8AAJ
	 E90oubY/VdziwBH8SpTwKaoHoDCoHVAdifxozdf2ZDoWhSA7uyxpdyOo3HLgmOkFEtkNE
	 BdlWGA7BUx74QOKWDRpsemB+tsPfJBBO5znf0ASDH4rflVyhBThXEHr0F+CH76xcj8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzgNqXgG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0010C606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 08:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzgNqXgG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC0F61F000DA;
	Wed, 30 Dec 2026 08:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620027;
	bh=j9VR7pKZsC2tHoAfumRk7QRGnsV7IkoB5zXYvfdIepY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BzgNqXgGC+lyIdhNxEOTbUFNW9tHphoeh9VRv2Oe0ecRcWFLwO/MwTm+YEQKYDvyf
	 kpIFARSIPg921FVife/WVoRy1zbeer7hE82ZLWBSAK3+OoyXd4f2XKo0FhZ36Hihdx
	 GfWrCCLEpmtxWn/OutsyIP7xm22gAapaQYUIAGGlRDkFBjhAOwfEmSSeiUBQvxAFkf
	 qJ+Mj8kvmWtTcPc2q9U+I+Jy0vfqHa3w2ZImyrjv/M841nXMPQnPTWtAw6f3YGlZas
	 ddCLItbNWJPprY+BQSWzwxkysFAAMMS/8rsVxYDSq6CR0jTWM4zKod5gRPrc0yzqKT
	 FqxUDjhtBGANA==
Message-ID: <sashiko-outbox-292501@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb-storage: sddr55: drop the card geometry together
 with the map
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weidong Wang" <weidongw@illinois.edu>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230-kbug-v019-v1-1-c701a80b45e7@illinois.edu>
References: <20261230-kbug-v019-v1-1-c701a80b45e7@illinois.edu>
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
Date: Wed, 30 Dec 2026 08:40:27 +0000

> From: Weidong Wang <weidongw@illinois.edu>
>=20
> READ_CAPACITY ignores a failure of sddr55_read_map(), and
> sddr55_status() frees the map on card removal but keeps max_log_blks.
> READ_10 and WRITE_10 then index a NULL map, or one sized for a smaller
> card, up to max_log_blks.
>=20
> Free the map together with the geometry, and fail READ_CAPACITY when
> the map cannot be read.
>=20
> Found by a formal verification tool (CN) and AI-assisted code review.
>=20
> Fixes: 1da177e4c3f41 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-kbug-v019-=
v1-1-c701a80b45e7@illinois.edu?part=3D1
