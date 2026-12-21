Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843735;
	b=wL0sVy4+ZlxSuaycWb4R5wHqn2e2t3DjwXejB9gtSo5+fw43l3EArK1Ihmt44l5tZa2T
	 ihL6vFyp5nHBeauYEjS6eW0RM2PHUYxk/4bS/czMalOcvhe7c6ZmIXvPiA0jv/k8pdKz2
	 8ZS6PbgsONCnJcRCy1HOqMMVPkRbyntt/gf6rT61pDaGc6DoA9fm0GKOEGULz2LkRv766
	 7NsFOos3TSzMZtWvlCXLWjer5QZutU/qH0e5GLrqvfLwOvNF4OIz5SS3j3hN0eJUgcU9n
	 An1/LgZm+V41ouEqsI7hqy3VM05yT3sHfSrpQm1U/hoWod403ZudN14MSEj1lTehu7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843735;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yOF0i5VjOjYPidgMiaVZQpeCb226dMScR8qpIFseKZ0=;
	b=RNLE/5Q2+dxk7VWQ0z5lmOUSydHtdJGkxTZB9nJHzAkHZpXXYj3Imbm4Crq8y8vcCOVa
	 1MJGeMtXhODp5iPKSFzEhPP+reLHjWuwMCG2frc9iNJy7T/juCvnmJknyAKorArOjRbYJ
	 zbzIWP7QMJhRhifpVOwasrnX4GZarLWnuONOiT8TxvA0LaJi9Y35nmpdyguoTDSEFBpWq
	 hQ7TJtYSgvro5Epx5/vH4xFebDP/iJwNZUZpacpNUpvgydfpu2xp6zfktvGH0ml8HLHv+
	 jxLTkSDv8Z7p569RUTsGwqI1TecgDN/ce/RM3G2kK5i3Tuj6SeU63HxGt9mlMG7+0SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TlyK4gPW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32FBD606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 09:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TlyK4gPW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8A581F000D9;
	Mon, 21 Dec 2026 09:02:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843734;
	bh=yOF0i5VjOjYPidgMiaVZQpeCb226dMScR8qpIFseKZ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TlyK4gPWLpWjX/c7RRvo25SmpOh0nCE1xNtEUBG3IrpIu40YoPq7/HPynOkzTNKmk
	 giMPPTSIhufZvO0rIiOgifxXadDZwriZU7A/NFsOMkqk/Zbhky8IxHhP3CPVsO5Kki
	 WrkLZ4LGJ8azbIo5BAJRsWkdpmS+wJ6+olIM/P2mdEtNNX8BTdy7uBbnSM5h+k9qNF
	 xZgLti+7u8FLDduDq57kxnfc8pnVO8urqAB55wQz6X0yUxntWP8qg4lb2n9MLArEVN
	 hXSiFaUOKD2l/MOiPnl7BzxBoQWLJXN9FORPiI4TZUPeBZlRpLXDQsk3OZ94cgizh+
	 Y+ZsAC2lR/8JA==
Message-ID: <sashiko-outbox-281300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/6] thunderbolt: Defer DP tunnel creation while DPRX
 is pending
Reply-To: sashiko-reviews@lists.linux.dev
To: "Basavaraj Natikar" <Basavaraj.Natikar@amd.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221084645.3177287-4-Basavaraj.Natikar@amd.com>
References: <20261221-tb-dp-pcie-v4-0-Basavaraj.Natikar@amd.com>
 <20261221084645.3177287-4-Basavaraj.Natikar@amd.com>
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
Date: Mon, 21 Dec 2026 09:02:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] thunderbolt: deferred DP INs stranded on consumed bandwidth
  read error
--

commit 0bb6d6fc47b47b9eea15296e0fbe1b899f2851a9
Author: Basavaraj Natikar <Basavaraj.Natikar@amd.com>

thunderbolt: Defer DP tunnel creation while DPRX is pending

This commit defers new DisplayPort tunnel creation in tb_tunnel_dp() while
another DisplayPort tunnel in the domain is still activating, and queues
tunnel_dp_work from tb_dp_tunnel_active() once activation completes.

> diff --git a/drivers/thunderbolt/tb.c b/drivers/thunderbolt/tb.c
> index 9377f04e6efa9..8c949a12dd876 100644
> --- a/drivers/thunderbolt/tb.c
> +++ b/drivers/thunderbolt/tb.c
[ ... ]
> @@ -1971,6 +1972,8 @@ static void tb_dp_tunnel_active(struct tb_tunnel *t=
unnel)
>  			 * CL0s to work.
>  			 */
>  			tb_increase_tmu_accuracy(tunnel);
> +			/* Pair the DP INs that were deferred */
> +			queue_delayed_work(tb->wq, &tcm->tunnel_dp_work, 0);
>  		}
>  	} else {
>  		struct tb_port *in =3D tunnel->src_port;

[Severity: Medium]
Can deferred DP IN adapters be left unpaired if
tb_tunnel_consumed_bandwidth() fails?  In that error branch,
tb_dp_tunnel_active() calls tb_deactivate_and_free_tunnel(), which does
not queue tcm->tunnel_dp_work or call tb_tunnel_dp().

Any DP IN adapters deferred while this tunnel was activating then stay
unpaired until an unrelated hotplug or bandwidth event.

Unlike tb_dp_resource_unavailable() on the DPRX failure path,
tb_deactivate_and_free_tunnel() leaves the failing DP IN in
tcm->dp_resources, so queueing tcm->tunnel_dp_work after the if/else
without marking it unavailable could repeatedly retry a failing adapter.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-tb-dp-pcie=
-v4-0-Basavaraj.Natikar@amd.com?part=3D4
