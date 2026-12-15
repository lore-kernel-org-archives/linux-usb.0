Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321782;
	b=Sn3qmcqXsft5OCzHUNA01RE9mgtOUB7WLadxV0pixrMyoEIovKgDTDKLx1saREJCaXJI
	 QUc4nBD6VH4wU5iSHOuwfH5IlxidiWV+2rIyCJV0gRE4wlXJ1LJ3GKC7pWfOx7MNavDYA
	 7eEMltOYS7W7pWPmbj4PI2cfhYYvPV03bPdxULRuV1mc5Rj7aQX/TYqlBY7e43eeyUy43
	 yVDhq9GWuT9YvjLDNd6ZOhsR5Ygw72AY2lZPX6twoMMP6Suh+yYl1OlKEN6b1Gn2/OZd9
	 YKiMAzE9b0UQoczFLaNh65HYn98sURZhd7n9VbcLeB3JmXGbHoJjRbv39w91YXNvoKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321782;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I9Ih+SBialhFkGixiEC7D2meFeQfWe06lliN/unOGzA=;
	b=QfPfSs+O8PyALKTtkyMfMAzNBgtN/b5EDihADE6gOXHCFKkh6BOl1/dIogzVBMNiKo0b
	 GDsVUuqzQAW+IzchTW12+fjl9K1wX2l+rnWIc3liUGKmPTCOkZrn/AjChNoGXjBg7KBik
	 Pbs8/CPd61/80FTQ8S2QG/jA50JX2JvhZqM1kYOpaVloKH4UFC1dRUBbd/uPYdR1Y2kkb
	 njtMVgCwS17sa7Ka3N5potTK7tPKGX/MRyG8aU4X4GZDeX3G/YcEAAYsA67bgSscx7gNN
	 O/TFUrzgYPRiO8/MHfO9DhKIkggxRTdzx9s8NF6ZAynpIs8ck7p4Lf2tI31BfFswHow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uwg4KwCG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB49606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 08:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uwg4KwCG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35E8C1F01564;
	Tue, 15 Dec 2026 08:03:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797321782;
	bh=I9Ih+SBialhFkGixiEC7D2meFeQfWe06lliN/unOGzA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Uwg4KwCGT7HSJWJnfjq/xK2xFSSYuCLDRbRnjymNqU0iSfaabHnfU/lzAtVi42kPV
	 1cdR6lae4W/Hd1iic+VsNc9YwXa4GxWs3HZ/Rdbd6y2XHmKXwb83C4b2e1rvEjVXMF
	 JzprI6Tl6mhz1prV6jh2S+CzW+B5mWOdB/y6IKZ9impbKcTRPeXi1Xm7cG2jrunL2d
	 zcDj4HbGWZZ1y0VN6Cc/6tMYUHH8F2WQWergCHIUEy7RyUl908dhP0pOsxyllT38ab
	 RWVH2NrLwlTOrYjhYPHysCbG1NppF0j3RYY/IQszqRQPg5c25CgQ7ur5rqXBuCv0M6
	 +9aSzL6uCu6Ig==
Message-ID: <sashiko-outbox-270157@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] usb: gadget: configfs: unbind before dropping
 strings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoli Zhang" <26031212468@stu.xidian.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215074701.2410546-2-26031212468@stu.xidian.edu.cn>
References: <20261214152141.35250-1-tkdkei@outlook.jp>
 <20261215074701.2410546-1-26031212468@stu.xidian.edu.cn>
 <20261215074701.2410546-2-26031212468@stu.xidian.edu.cn>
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
Date: Tue, 15 Dec 2026 08:03:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: gadget: configfs: missing Fixes trailer on syzbot bug-fix
  commit
--

commit 959dedc08fbe1a5db0b244340ce4f2296e4307d8
Author: Haoli Zhang <26031212468@stu.xidian.edu.cn>

> usb: gadget: configfs: unbind before dropping strings
>
> usb_gstrings_attach() copies the string tables but keeps pointers to stri=
ng
> data owned by configfs. Removing a language or configuration string group
> while the gadget is bound can therefore leave a later USB string-descript=
or
> request reading freed memory.
>
> Keep device and configuration string data in fixed-size storage so an
> attribute update does not replace a pointer retained by an attached string
> table. Serialize in-place updates with USB setup, and reset cached string
> pointers and assigned descriptor IDs during bind cleanup.
>
> The gadget bind callback can run during dynamic UDC reprobe without holdi=
ng
> gi->lock. Protect the configuration, language, string, and function lists
> with bind_lock so bind callbacks cannot race with configfs list updates.
> Track active binding separately from udc_name, preserving automatic
> rebinding after dynamic UDC removal.
> Unregister an actively bound gadget before removing bind-visible entries,
> and unregister any remaining driver before gadget_info is released.
>
> Reported-by: syzbot+87802e8946bb3ca6c325@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D87802e8946bb3ca6c325
> Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
> Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>

[Severity: Low]
This fixes a syzbot-reported use-after-free when dropping configfs string
groups while a gadget is bound, so it should carry a Fixes tag for stable
tracking:

  Fixes: 88af8bbe4ef7 ("usb: gadget: the start of the configfs interface")

And optionally for the arbitrary string descriptor drop path:

  Fixes: 15a7cf8caabe ("usb: gadget: configfs: Support arbitrary string des=
criptors")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215074701.2410=
546-1-26031212468@stu.xidian.edu.cn?part=3D1
