Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883286;
	b=vnzotwKMBT32ACc07y/E0pQpeA9LAoypKyPhyOIGFJiYL6YD7WmRiwSvVAJDWR8hpxH/
	 V8Vd+KVI5SUksOr/ZaXWaJfAe+j4Q9TXIZQykMHNiIU3QZQGRew+TkvYotQ434v7Ml29C
	 N6qsh0iMLuWFbF2nGsz043pWq8WQ/EQLOFyecATSS+XKm47j8XduQPvQhMGModWZ/2DBD
	 4XCmlcVqQPefNtrECVTfSYehun2mnpFJmEZ3wrCq+yN232iuG1zAb46GLtv1UyxjaAeoW
	 bYNXk4vseK2u0hfY1q/Z54PKtk7vRXjXsYXZT+M5kDT67KjlEmKpCSztdH7TMFD4SKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883286;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NDkLEhGVBq8x279dzegWWRaJStQOMPBwabMc93C6euw=;
	b=sIrRhPFtBb1GL0ayY8nDlk//ZAkb4zIgP1DYGllimyYRTk5UZW65CvZKe0c2jmDyYjQ2
	 miSVbrWATHibFql+4o9hWTrPaE52Pr8KyjXFS5JPIVt3rPmnJoMytsKwDqvm+ZdcEEhQT
	 iVoQ/oYd44Ey2LNO/w0okiAaDH8AiX9Ml0sMZfx6rHOE18UTY7YOaoZXi9SriKbdo8RZD
	 Ahv3KnO0mo8IG/3BA10MQQ2Ac8WSEsBDU6mhZoGRmj0vE+VhCV6DqhN8ShsFGCvvXIAah
	 MOhD0K/Wb6ZDQA59z3eViYpSJqIkv06+/38xqCtaNephK/311yjbyhVB+2aza6eJj5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6FU5ISx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA74606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 20:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6FU5ISx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 668831F000D9;
	Mon, 21 Dec 2026 20:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883286;
	bh=NDkLEhGVBq8x279dzegWWRaJStQOMPBwabMc93C6euw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k6FU5ISxrzzRN/CLbWM81xge3CAVsFZnC6HhOcENHjRJ+IRyE3aOk5XkyUPkTMUG9
	 dJxGZ9zKbyD0qSbFwukOlExp0x43EYO+3DFpLtkAy2fGnwlrt1N2N1FI7qHh81XEF/
	 g8MvagknPlBVd5fO7jKDHBTvZqd0giTe0NTzGW8kasF/a3mQUMr51mxTkj/DRQyLfM
	 qJV+bI9jiwpHJkaT0oZNIr/9Gam+FOrOeSt/rrNp/+KnVHPorZCXZ7OZjtzgQkarm1
	 cZBXaa7GoetQRSRlNMscL7o/W7yHjO5spmtFUNy7MIRsVyz5CrAtFx9NZHtPxYlqYi
	 NYQGSPRnFYJ9w==
Message-ID: <sashiko-outbox-283120@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] usb: storage: sddr09: fix OOB access in
 sddr09_read_map
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-1149-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-1149-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 20:01:25 +0000

> From: Haofeng Li <lihaofeng@kylinos.cn>
>=20
> [ Upstream commit 9165204c17a38f599713e22087404e32faf1aa7c ]
>=20
> sddr09_read_map() builds the LBA <-> PBA translation tables while
> servicing READ_CAPACITY.  The logical block address assigned to each
> physical block is decoded from device-controlled redundancy data:
>=20
> 	lba =3D short_pack(ptr[7], ptr[6]);	/* 16-bit device value */
> 	lba =3D (lba & 0x07FF) >> 1;		/* 0..1023 */
>=20
> 	if (lba >=3D 1000)
> 		goto possibly_erase;
>=20
> 	lba +=3D 1000*(i/0x400);
> [ ... ]
> Assisted-by: opencode:deepseek-v4-flash-free
> Acked-by: Alan Stern <stern@rowland.harvard.edu>
> Link: https://patch.msgid.link/20260821180116.3490884-1-lihaofeng@kylinos=
.cn
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-1149-sashal@kernel.org?part=3D1
