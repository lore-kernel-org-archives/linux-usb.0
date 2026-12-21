Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865542;
	b=CY3WM9kJGaMGkgPow1xOBtQKEcveLjU9OZWcZGWVV2POfg/2tjkKEPnz8WrqJKUNgqQF
	 cV6y1P92dED+j4YPYRa4q9f3g1wU+yzr6TslJF2kyo5mtZZBx3gvNVC05ADvf8Sf3lMgL
	 lqHR4jY0kiCELfiWbn6WRoIZk6c8Ae0RZ/Ajr4GnYVl3i0Zishuf0EfrY81bV3pXWJmXo
	 9IH0K80of6zuQ7+1pPaJQhlOcPsGG3XglQSs6am5azLDbVD89Z3sFaRSHmwZ2gW1tiqiF
	 3+zoFrf50dgV4VkQlu0xgAPoXQAScmDGYo6Aotkzz5U+N/03zNPYL5joAXiUy8S6CJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865542;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l6RduLQLGgK9zC/YLuWd8SAWp9fpuiF3GZV8Pwatvuc=;
	b=yp9g6HDmUguQPh9Oe7adDJ3g5lTMfkVas+uOtrzJtRc7on06rW+Mr6Gy+XfIkwi94LAG
	 uvu+TdBDkX2P1jcwSC5l8wLxdv+ewi9Lgl/TpUcMgJQH+IJ5CnIXjVpdvQe5L1aqUyFNQ
	 gr7+OrzsnQBidOQwfPZpCcWh8tEx/kM+GV4T49/dHSKbGI+AvA8G26F1BmhvRXQDvHHii
	 VUEamxe+gDOhA1tx0hXkgDsTbddC2TIsJfpDY9Uv3Q3+GM0qYyQF9J9UNGkAlJe0fHvRH
	 HG2PIwcKYbCwnKpwsrb5hRT5dr6q5SvejVjYtQetjuNkHqWxtNzOs1SxZIabOcQwasQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FK2qL0Rc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D55606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 15:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FK2qL0Rc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BDA71F000D9;
	Mon, 21 Dec 2026 15:05:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797865542;
	bh=l6RduLQLGgK9zC/YLuWd8SAWp9fpuiF3GZV8Pwatvuc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=FK2qL0Rc52R1rBi0EW7EeBwgTixjSug0FZao9N34fPtyLDNKEAjp/AAPiwX1+dSsd
	 sKxZbmFCKNVB26R1dQQUP0gwVXJ7wJrvkhnipeU/yFMVn5PEn/Y8SFSNqEddRCBTf2
	 UySUvkooLDhT7KFp+bt/FqJmuhKPuVkQli261PEVaIS87n/HpsGb39k4/PRrDmudDv
	 dTaQU7pMvdBwB8VEuG9s4jkdrVpVBxt1BjGp7s0p1s2xYQq2jvTS+nFpPhSxh02WBj
	 E1U2qPVJz9g1Yw2/KinyVBHbk/FcX0Irnt1pdOj9PA0RtTw7umeZB1HDCXfRaoYJ4S
	 G5hs6ZlQ0HYHw==
Message-ID: <sashiko-outbox-281859@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krystian Kaniewski" <krystianmkaniewski@gmail.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261221145516.1166281-2-krystianmkaniewski@gmail.com>
References: <20261221145516.1166281-2-krystianmkaniewski@gmail.com>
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
Date: Mon, 21 Dec 2026 15:05:41 +0000

> When a user writes a file path to a configfs attribute (such as the
> lun.0/file attribute of the USB mass storage gadget) and the path resolves
> to the same configfs filesystem, lockdep reports a recursive acquisition =
of
> the sb_writers lock on the same superblock. Because configfs attributes a=
re
> regular files, vfs_write() acquires sb_writers via file_start_write() for
> the configfs superblock before invoking the store handler. The call chain
> vfs_write() into configfs_write_iter(), fsg_store_file(), fsg_lun_open(),
> filp_open(), and mnt_want_write() then attempts to acquire sb_writers aga=
in
> on the same superblock. Because configfs and sysfs cannot be frozen, this
> report is a lockdep violation rather than an actual hang.
>=20
> Fix this in fsg_lun_open() by resolving the filename up front with
> kern_path() and validating that the target inode is a regular file or blo=
ck
> device before opening it. The resolved path is then opened with
> file_open_root() instead of filp_open() and released with path_put(). The
> type check of the opened file is kept as before.
>=20
> Fixes: ef0aa4b92cf1 ("usb: gadget: f_mass_storage: add configfs support")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemin=
i-3.8-flash syzbot
> Reported-by: syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dda381387152f0dd8bedf
> Link: https://syzkaller.appspot.com/ai_job?id=3D51bc4b0c-018c-49b6-ba27-c=
5a411bdae5b
> Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221145516.1166=
281-2-krystianmkaniewski@gmail.com?part=3D1
