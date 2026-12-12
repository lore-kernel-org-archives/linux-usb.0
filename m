Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099737;
	b=L4+hU0R1598iVmtHJVXpXeyA5Uh7ESiq8iJYKpx6P4fJyPA+LF7mADDdUuRcdngfvmmi
	 YiFW+R7AU2Antvd2njPwoJHjvZt+m5j+7hG4+WvxjIvGzzebFdhInI6gK7oOQkTuvzw/3
	 g9eWGdG1STv8+PR6fil0wTufxid80x1DoZgo4vSW9KRX1XKmE/RcU2vjgo9oaFrKv7ulh
	 QZ7kGnS4LvnV4WvrjzTCMruScAEugh2xH7oGScOoQ5/U7pzoS5l7eHHXIMVTiJKgY3+aR
	 TZl51izaX8xlf/YVKja8OYlHZjmPVgwL9t1n2moCLsc7fkjLzFAfeN/Pq11uiyNn9wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099737;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t4Lw8u6KlrnIGPk6xKxDBipUL7+Wwgc6KgRjUGGds5w=;
	b=MytXvKPMZwkdeqBYJtBZfJ+KXC6snFV47Z9NQ7wabl+Qbeei2znbpzE7Wub/ZFVududi
	 NDUk6i9qP1H1lxm+aVZvx1o/xRBuRYKCAYX/I6x2ivwsIsgEyhSlpS6yU/k/LjDb4vMj7
	 RF3zBqfiz2Nd0BKx4Tk7BfnxPvMqERh3+owF6OrVvr3t5zbthXNgs19l5LjzoMIbsobUn
	 4CcSg+ILq0QxF5g9MqzoXizR2tpexG60ZzD2xe6xleAcxOCtdCWaMG4GBJxRpRS3IQpoI
	 SoMfTAwjZ18WJDJj6SvZ85YwkputG6h1XPQ9iBCBLF8CgCfJTG8J6juWpSlMo/itiRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4IwTVwF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB283606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 18:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4IwTVwF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D3091F00936;
	Sat, 12 Dec 2026 18:22:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099737;
	bh=t4Lw8u6KlrnIGPk6xKxDBipUL7+Wwgc6KgRjUGGds5w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E4IwTVwFadpt9JDXXR6Ql2lnGATyCyJto8xQP1pfiYLbeJHfz/82j6G2a/skjY3i8
	 u+tNcaZrr5pCfGNDDocFvG06cDJP2V8GwPBJU7oj+YWu4iAMrQpz1KRCwt9wWfBoON
	 TceHXw3dmS1DuN4TIGeGZAXMIK8cnrfA0D8NM6EG8Uymax5JggzRmYDs+H+jErvYBI
	 PppOnldd+1vc8gItrwUNcvjb4xcemFDyS8KyvH9xAu+a4KKSKbIQFcZ29aeziDPWH1
	 bSSSsKe1aEdqetJ5KME7YJmvhH5h6NM80rU9E9EWZNx8dKzMTMzBkhDsfQ3HArmq2n
	 uNJShvKKnqCRA==
Message-ID: <sashiko-outbox-265867@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] usb: gadget: f_fs: fix use-after-free of ffs_dev in
 ffs_data_put()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammad Mosafer" <mohsafer@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212181421.155780-1-mohsafer@gmail.com>
References: <2026121110-had-gooey-933b@gregkh>
 <20261212181421.155780-1-mohsafer@gmail.com>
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
Date: Sat, 12 Dec 2026 18:22:17 +0000

> ffs_data_put() reads ffs->private_data before taking ffs_lock: the
> pointer is the argument of ffs_release_dev(), and only that function
> locks.  If ffs_free_inst() runs in between, it clears ffs->private_data
> and frees the ffs_dev, and the putter then reads ffs_dev->mounted from
> the freed dev.
>=20
> Commit 8db30c7c072a ("usb: gadget: f_fs: fix use-after-free of ffs_dev in
> ffs_free_inst()") closed the wider window in ffs_free_inst() and kept this
> read in front of the lock.  Read ffs->private_data under ffs_lock instead,
> which is where ffs_release_dev() read it until commit ecfbd7b9054b ("usb:
> gadget: f_fs: Fix setting of device and driver data cross-references")
> moved the read to its caller.  The ffs_release_dev() wrapper has no caller
> left after that and is removed.
>=20
> The plain reproducer for the syzbot report does not hit this window: the
> [ ... ]
> Fixes: ecfbd7b9054b ("usb: gadget: f_fs: Fix setting of device and driver=
 data cross-references")
> Cc: stable@vger.kernel.org
> Reported-by: syzbot+6227549bd2c8a1ec8ba0@syzkaller.appspotmail.com
> Link: https://syzkaller.appspot.com/bug?extid=3D6227549bd2c8a1ec8ba0
> Signed-off-by: Mohammad Mosafer <mohsafer@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212181421.1557=
80-1-mohsafer@gmail.com?part=3D1
