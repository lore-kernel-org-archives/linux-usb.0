Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429260;
	b=bNYeF5iHBfI2WJXVeM2TDZn6nf5YSgVEdwyn5uev1e0Rtme6x8F3oU4C708h3wEp20Yl
	 lrvweYfznB9+/ks6BTbuh56kqIISlzax0l5ACQLDfRSxVQl3XKBJnrKCYCyE9YbyeEIr0
	 UGP6Bo3Kg3MrjjOj7XEVe6LvBP5MPOJWh0YJf97FGdz2e65cDIdxgR/Sqy5etBHb6vmAI
	 1/TNcEGkzbP2qGwWIPE2uimaTLYoI3PrH4CNDwSN3+PsSVcS5yhnaPLSXGHs9TJpzYwUG
	 HCCPNMRluI9AQXazaSZveJgfOk5qHfL4yOBxTpfRHc4acnjatMfEYbmA53byH5n4v9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429260;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vkFNo3vCTC6aQC/DrbsmNCRg2eQ7E8RgSDByuY6ZFhw=;
	b=WE/wK9h/9L3wu1CAacg0ACEXr+zMGFxaf4syJz2LhF4ZBXxqh4y5UueVFHtBolRY46QT
	 8Y/n7umT9OXMPq57Bj0zbiKhYkp5x8+2TdiTcBdZ7Z/5XRao4jctOuHfvaUOajcdxIVoi
	 +E0Zk3jA6DExFnCc59IaVnvLf7l0Vq7BPfJWCiJ8x4lMxv3aLhRf3ISqfbzeTNIsspBdj
	 KoDSOdz9iLYKT1nPfCRzcPAFk3NzOkRBfHeb9DSJV5kUF1wVGBnUrNBk/oPCd19x5N6nV
	 bWvpWMlc56Q274o5HLLa4GxngENRyqS4agTZknJMYqGjhaSol5QS+uFtAEqUsPJvJJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kOg7sAgl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F455606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 13:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kOg7sAgl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5A0D1F00936;
	Wed, 16 Dec 2026 13:54:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429259;
	bh=vkFNo3vCTC6aQC/DrbsmNCRg2eQ7E8RgSDByuY6ZFhw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kOg7sAglcIT5KFrsLLYVVjoK+4qTPDK02sEyTfH6OUgTt6/ru3h5eWmVcaynANEYM
	 o2JKPoNRzxcZL1tVnGxaZ8uU22Hi8uQOuxq46oHQh9ZiGkOjEfXYnyGN3nae55iAnI
	 KLhdvChcOub+39XyDxAsWL0lszMx2XOn1LWIbMOphCKAnl/ihl5rl127+EfFtlA8tW
	 aW6ItdjN4MQ/xGLjiX1ZSdHNuwA7tkP8LcwQemesHp0tojnpOhbHlb+GPpyWgav0zk
	 OPqax9R3RHYC/0d5xtwDuaM/korcges1gYjmxMykqDow5N6w2lNCG9nb/0S8+AbCJe
	 IGSNLFfGZxUAA==
Message-ID: <sashiko-outbox-273113@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] usb: typec: ucsi: Fix deadlock between port
 unregistration and DP altmode work
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpYS1MaW4gS2FvIChBY2VMYW4p?= <acelan@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261216134437.2156407-1-acelan@gmail.com>
References: <20261216045006.2076332-1-acelan@gmail.com>
 <20261216134437.2156407-1-acelan@gmail.com>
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
Date: Wed, 16 Dec 2026 13:54:19 +0000

> From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
>=20
> Since commit 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and
> ordering in port unregistration"), ucsi_unregister_port() holds
> con->lock while it unregisters the partner and its alternate modes.
> Unregistering the DisplayPort partner altmode ends in dp_altmode_remove(),
> which does cancel_work_sync(&dp->work).
>=20
> If dp->work is running at that point, it is waiting in
> ucsi_displayport_enter() -> ucsi_con_mutex_lock(). That helper only gives
> up when the connector reports disconnected. With a monitor still
> attached the connector stays connected, so the work spins on
> mutex_trylock()/msleep(20) forever and cancel_work_sync() never returns:
>=20
>   INFO: task kworker/u98:3:351 blocked for more than 368 seconds.
> [ ... ]
> Suggested-by: Andrei Kuchynski <akuchynski@chromium.org>
> Cc: stable@vger.kernel.org
> Reviewed-by: Andrei Kuchynski <akuchynski@chromium.org>
> Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
> Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216134437.2156=
407-1-acelan@gmail.com?part=3D1
