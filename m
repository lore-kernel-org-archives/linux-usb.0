Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844097;
	b=mtQHzKHHsBlQujMfQQ9LuMnsZ82N0jeBSlpODf/Zsexa951B76CRVvVnCy/V2CmhWhY9
	 07BgEIwnDX8UMiF8kqOfNPTI2gbyFPy3T5KEAZGLo0MyHUMUcHQydpst+soaBvdCvAw6d
	 KebLyhuFX5mATekZrPIEmERUUUbPE478nUIQPNc565XiDUZhCmN6FQVcwMocFcM5x6jRh
	 AjY7RLX3HIR5pZcqK4+PtrYQU9ANREuAdiggZMSthRJw0aQPTHUgT7+RXr3ak5pGuDq1U
	 C8QvVm+AgTgLeKpoYuvAbyjeEA/+y0iZtas9FwPLGUR2mXjxQJlJRbopRUm5KCZcB8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844097;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oaEncSVGUE9eIxeMfe/LR38Vwn3gL9nNhRtqikzk85E=;
	b=WMomjX/2J36HvDOJgmdutaQv8KfVHhjuQPQ4QOj85YydidgiJD5+es9WZZvjZIiUycK1
	 GA2gdsKiYBifxxO4S6g1XCNgegCOBIOEZWLcG4QIfj9PdyzpVKY2nr81oCwSzAMbnQUm3
	 m3sDXlhZKLHB5SIc6KuearjzZtYPwtaNOhG6Ve/N/4mzzA6li6XpRMIDJ2HQznubUd2gz
	 FDIA4l3r8k1GqZH/KU+SDPM+umiry15p0HQp8uk+noiYLn7wnT77yODSmYsJsMjRkkJMe
	 QfsGgQKbE23W1wHG2v3cxqaApnOWDNIvwseQDQvNlt1Dkt5LPmI8JbbardJb0dGXCXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9zo4VKt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1F7606A683
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 22:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9zo4VKt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0C9B1F000CA;
	Fri,  1 Jan 2027 22:54:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798844097;
	bh=oaEncSVGUE9eIxeMfe/LR38Vwn3gL9nNhRtqikzk85E=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=T9zo4VKtoAZCYEzWQniaL90bDxofbLJFYaWYdBX7IxlYX9w4btnj/rkbWCrC1SJy2
	 AJxy31rsRHZXDJ7tPx27HAyn1b9PcQkh0NZYBGj9foNTBb9eMxm0FhFGE6pszRb1we
	 3OTRL6MIc1/RVZV+5M9yZF3imhaEjXLA87prrPjTgL61uq4tYDqjXf2m9gCe2/BLaI
	 9QHjb44ubYG46bzGBl3BCKy3U+g82JqBphHVNcwjosqZkCJSbFMKZRIrM1jVvU9UlT
	 pfx0aRrd1kX3GVxSssWCb5E0/8p1CiEU9o1YnlyqGSG5EAgAw4ziLMi9OrRUORXkbr
	 3dCdt/GhpDtGw==
Message-ID: <sashiko-outbox-295074@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: serial: ti_usb_3410_5052: zero-initialize
 ti_uart_config
Reply-To: sashiko-reviews@lists.linux.dev
To: syzbot <syzbot@kernel.org>, linux-usb@vger.kernel.org
In-Reply-To: <7e36aea0-4ca4-4529-a326-be8e4e083d82@mail.kernel.org>
References: <7e36aea0-4ca4-4529-a326-be8e4e083d82@mail.kernel.org>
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
Date: Fri, 01 Jan 2027 22:54:55 +0000

> From: Chase Fiore <chasefiore@gmail.com>
>=20
> In ti_set_termios(), the 10-byte struct ti_uart_config buffer is allocated
> with kmalloc_obj(*config), which does not zero the allocated memory. The
> cXon (byte 7) and cXoff (byte 8) fields are only initialized when
> I_IXOFF(tty) || I_IXON(tty) is true. When user space updates termios with
> both IXON and IXOFF cleared, those two bytes remain uninitialized slab
> memory, are read by dev_dbg() when enabled, and are sent to the USB device
> via ti_port_cmd_out(port, TI_SET_CONFIG, 0, config, sizeof(*config)),
> leaking two bytes of kernel heap memory over USB. This triggers BUG: KMSA=
N:
> kernel-usb-infoleak in usb_submit_urb with bytes 7-8 of 10 uninitialized.
>=20
> Replace kmalloc_obj(*config) with kzalloc_obj(*config) in ti_set_termios()
> so the entire struct ti_uart_config buffer is zero-initialized on all pat=
hs
> before it is logged or submitted over USB.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+5787ec80ee492e6a02cc@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D5787ec80ee492e6a02cc
> Link: https://syzkaller.appspot.com/ai_job?id=3D1033295a-6efd-4049-9ca4-3=
9ddf69ed7f4
> Signed-off-by: Chase Fiore <chasefiore@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/7e36aea0-4ca4-4529-=
a326-be8e4e083d82@mail.kernel.org?part=3D1
