Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039093;
	b=22/To5D39RlQmBin4ooGFtKuNKxh7esAgL7vi63EYW+AWPC4eqLSih07qUbh3N0lkHZP
	 DGHtaY22BbuQn9wWkrgowpdMAVsXf+y8xpSsVdZj3CXAH2npCjP/AiynZCgH+GhKq5TV6
	 b4j/PGW9lpg6SKRuMm5W5dtcvAOMQZgOI+Weto690KhOYvub5QI4RYgs6smoqJ3s4tdFi
	 cco0TSwS+bGzuYcm+XXPIarOu6191Y4xhXhxxfM2Y2Dxnog9ZAT+HRiuoVjyurwIdboLk
	 EhA1AUQ9o9qCIAOTIY1zXKcnbWINvIvlS2TYietpp5YE2xJHaKslHE6aWjxmR0VbuGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039093;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SIhsFfIkIXPg1YyqHbQQeVga8ixtMh5Q7QulyaZoVKw=;
	b=iTSLxlqUNszw5TCCPRcaAuLAKk70491GB8Klomx79SkfNZ/TjhqD9hdNfbDMto2nL46Y
	 gQ7g0+I8u59U6i9Lcg3A7yEB8VD/+6P+5hTan5MvBlUnNomzmi/OpbzpfdzoW7X9l2MyN
	 reT+r8djOqmVnr07STnE++d7jzjf/RUeCo5UuiGp/ULQF5WUSOhwL9Hjd1E+It4ULMFUh
	 EgsMOsV5ooPEJoXNz5w1dxvWBiLkxXPGgyzQCSn/tiQIWESSYpjLMxkCpiNM+uGGrDxO6
	 SexHXlZ2xHC/3C088MR6tFY/Ik1OAJqcOaBeVm886GaMBI4LC8smbeoDLqEveVeoYcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0kLqf40;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75E1606A31F
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 15:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0kLqf40
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60B1B1F000D9;
	Wed, 23 Dec 2026 15:18:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039092;
	bh=SIhsFfIkIXPg1YyqHbQQeVga8ixtMh5Q7QulyaZoVKw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=C0kLqf409zs5LjG0Pm/QF3Sem7D7oHe0NYOOAEc5r6tWnA8l8BK4HmkFRtOU3ss68
	 wMcLe5l12KkZZ595Cc8we3VOWVX9MYiu8+fo0Nq4/0jTZwmlP8+Jz6bmBT9HpyKkX0
	 gLa0KPYaAuiGuhTnylwf8LtaxATe4DYkyPwVJpDChKh1tc2Iz/5OyPeuVyKwI0UG5w
	 UGvr1qh25aaVK008VRZ5wcDNfBaXeLnCBw9KvOImFgbxcbXAH2Mr1tUImaF9nn1bOb
	 x+/BG48KF7x6VgC0W75WoXzL/rMSGw6ZprfeUr1hcC27PSk9C3BpBlbv3CMzYmYwZn
	 J9MG8JpGRIJNg==
Message-ID: <sashiko-outbox-286336@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krystian Kaniewski" <krystianmkaniewski@gmail.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261223150726.2436905-2-krystianmkaniewski@gmail.com>
References: <20261223150726.2436905-2-krystianmkaniewski@gmail.com>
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
Date: Wed, 23 Dec 2026 15:18:11 +0000

> When a user writes a file path to a configfs attribute such as
> lun.0/file and the path resolves to the same configfs filesystem,
> lockdep reports a recursive acquisition of the sb_writers lock on the
> same superblock. Configfs attributes are regular files, so vfs_write()
> acquires sb_writers through file_start_write() before invoking the store
> handler. The path through configfs_write_iter(), fsg_store_file(),
> fsg_lun_open(), filp_open(), and mnt_want_write() then tries to acquire
> sb_writers again. Configfs and sysfs cannot be frozen, so this is a
> lockdep violation rather than an actual hang.
>=20
> The extra write access comes from the last-component lookup done by
> filp_open(). For an O_RDWR open with an uncached final component, the
> slow lookup calls mnt_want_write(). This recurses into sb_writers when
> the backing file is on the same configfs superblock as the attribute
> being written.
> [ ... ]
> Closes: https://syzkaller.appspot.com/bug?extid=3Dda381387152f0dd8bedf
> Link: https://syzkaller.appspot.com/ai_job?id=3D51bc4b0c-018c-49b6-ba27-c=
5a411bdae5b
> Link: https://lore.kernel.org/r/b2f6dc55-7c79-4d46-8c1a-e94c41cca331@rowl=
and.harvard.edu
> Tested-by: syzbot@syzkaller.appspotmail.com
> Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223150726.2436=
905-2-krystianmkaniewski@gmail.com?part=3D1
