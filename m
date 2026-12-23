Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027310;
	b=zL2srOZpOoX/EHYHAQT0FSzx3OHeZVyXkRdecyldwxzZve7wqxU9CQjjyYEhrNuvTdBl
	 XziO58uI8c476moY0YrGUE0a3pD3/PmwAoaW6rkTvhkAZbrCvw9u5c9feaI5vwBTj0NH/
	 lNbyECKMXfSkMiS4udsGgi/Fjsw6FJKEEQ/EVzTwlvpG+6Y0i3pjZ+oJhgYNwGrr94SQ2
	 Bkn4Tyk1VHQCEcyVvzZMrtIU4HLvOfeH9aSMCsmkd23ZaRJhW5x6txejsIN742MpFQHof
	 PFNRhsekmjDg0tlY/+63v8xVNWRPjifMtTtWeko+3NrKK6UPeEA+KUAOH/qPcbiNwSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027310;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wRz/CWnb8Lgk8e6gjhvZbitBmRaanxYEYz/3FzDnmz0=;
	b=0o+fYxYYZSJg5akbejnNoIe3xlvggHAM9D48v/eE1KfNPnBEQScBjtVzCHUDV6fa4/Lo
	 WDfsyjnfH5H7FMLGqQDR6mPcjE1EzYvVsyqZOP0PhrIgTITIBEQcRPZi2pfvSxkPxnbmz
	 an/A/UaTpTwWcVY5RWco6ednqVmxz1r0L0Yr6taTDyQ+G0vuWJ/6aNHZdxOaQHamBWBmX
	 VvsclSY+vP0RZByoCm9hgk4sdC8yqtMvdUuh5YKFDnlQuq6Ke8YfDZ4ADy+fCUTy4ILdX
	 naTLzFTU5KSoxCv5ETUgDIw/XL1ECb39NKz78NtWlWomOmegOALQzAnvQ2qzWwTL3YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpLRD43l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE16606A336;
	Wed, 23 Dec 2026 12:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpLRD43l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 807EF1F000E4;
	Wed, 23 Dec 2026 12:01:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027309;
	bh=wRz/CWnb8Lgk8e6gjhvZbitBmRaanxYEYz/3FzDnmz0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kpLRD43lsoLDMNB4uU2QYegTg2L5VIfBw1vDTBDT2mdqNRwySdiePm2FHOAT8RBda
	 3QmeOAGM4eayHTPJdtIlICXvWyFaYyLXa4mTpVlr6eXQ0gkUaSPbPS/yQNcFlVJp6V
	 cDxpvNxnc6vYtOPFnDw+dXCnQ7rPrfcxBe6gOGqmF3n/J5YS9hcDDEemiOkA6PY3JQ
	 Ig0HWKBOhX3qPHHVIigFoYWNoNNN1XKgTfp4tLBbE1fANKiZomopwrNlPL7UGsJJxy
	 RwiepxugxuvJfe1TIiio5VZ53tEJre05MQxXiWGOeLE6b1dyh0uyhxU09IPsgH4YWy
	 73bc/xbWgWRXg==
Message-ID: <sashiko-outbox-286042@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/7] usb: typec: ucsi: Clear the connector state on
 unregister
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladyslav Tymoshchuk" <tvlad744@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org
In-Reply-To: <a4d060a57849c9830981217edbd5e6ec203a349e.1798025833.git.tvlad744@gmail.com>
References: <cover.1798025833.git.tvlad744@gmail.com>
 <a4d060a57849c9830981217edbd5e6ec203a349e.1798025833.git.tvlad744@gmail.com>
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
Date: Wed, 23 Dec 2026 12:01:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ucsi: Fixes trailer cites c1b0bc2dabfa instead of bdc62f2bae8f
--

commit 41f4d1f20fc095348bec3d72f3f1c03c7752004b
Author: Vladyslav Tymoshchuk <tvlad744@gmail.com>

> usb: typec: ucsi: Clear the connector state on unregister
>
> Glue drivers such as ucsi_ccg, ucsi_stm32g0 and ucsi_glink register the
> same UCSI instance again after unregistering it. ucsi_unregister() leaves
> ucsi->connector pointing to freed memory, ucsi->ntfy set and
> EVENT_PENDING possibly set, which leads to use-after-free, double-free
> on a failed re-init, or dropped connector change events.
>
> Clear all three on unregister, and protect all accesses to ucsi->ntfy
> and ucsi->connector updates with a spinlock so a concurrent notification
> cannot schedule work on freed connectors and recovery in ucsi_role_cmd()
> does not race with unregister or stall with notifications cleared.
>
> cros_ec_ucsi can also call ucsi_resume() while the instance is being
> unregistered. Clear ucsi->ntfy before canceling resume_work and let
> ucsi_resume() check it under the lock, so that resume_work cannot be
> queued again and use the freed connectors. Do the same where ucsi_init()
> clears ucsi->connector after an error, because an earlier ucsi_init() can
> have set ucsi->ntfy. Connector work can be queued there for the same
> reason, so cancel it and clear EVENT_PENDING as well.
>
> Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/all/20260903030356.58597-1-ivanrwcm25@gmail=
.com/
> Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>

[Severity: Low]
Should the Fixes tag point to bdc62f2bae8f ("usb: typec: ucsi:
Simplified registration and I/O API") instead of c1b0bc2dabfa ("usb:
typec: Add support for UCSI interface")?

In c1b0bc2dabfa ("usb: typec: Add support for UCSI interface"),
ucsi_unregister_ppm() freed struct ucsi itself, so an instance could not
be re-registered.

Commit bdc62f2bae8f ("usb: typec: ucsi: Simplified registration and I/O
API") split ucsi_unregister() from ucsi_destroy() while leaving
ucsi->connector dangling and EVENT_PENDING uncleared.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798025833.gi=
t.tvlad744@gmail.com?part=3D1
