Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613470;
	b=CIDg880HCLIbgj5jhJtP+l+ClyMGSVETCrXhZ7epz7n3vP51BSk46GMg0eOZI6G+wt7W
	 jGn7mnYu2TGRTdRy9SlppWFHCDv2F4JCItV+dPRVLMJ9uJ4ZJkuT4yKToYGxYmFbfpPzh
	 Qb1INAKIuQjnHA4dMQSwkZFNqlc43fslR/XpeINJIrnQkdmRVkS8f+On8RxviCB4BB24o
	 MECc9jlSNS72g6NzL4HCSP4/6T29tzEALGUw6AmjXqD8ZK10NhTDqcminW6Kpy0Mewte1
	 xBQPeQMs5ior68mRMGsvxkhgj0CoNqnT6ae7V1aKptfzgRlGTUkM76mLTOa2BqMRM2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613470;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3KGlb/ajq8KwfNyQs9431DGeOa9TdMGmdVTQ1iYxlwQ=;
	b=gOndEZQdIQcNIkI5mwRjypMYMbSeGnO7Quf3hsGv62z/bDubi0/lSjXhcgmPpwMgHV8n
	 V74ETCIye5x1hGxd9/l6KmBsg2FzsfkPUV1DUs1CEHfB/RbxL0fHPXgchRJOVyeIVjf4S
	 sfA0v8s8277cIWDdgp9ndo0nIwsSFMJ2coz8fk1hEcmRD7O1oGxIyabZ9xBaars3DbhpN
	 sbd7KLAU5mowXWC19INXgKXOtP/3Ktyuc9P3Pmq28XyfCPQtK51n6G/1GH75zOYJFcrwR
	 OOMT3ZkJzBQIKwVLUIsZaDNgqanVApFyThIN3jxoLfSypDdpMIWTZ917gz38OyCUEPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fm2Hd6+3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1147606A337
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 17:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fm2Hd6+3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BFAD1F000DB;
	Fri, 18 Dec 2026 17:04:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613470;
	bh=3KGlb/ajq8KwfNyQs9431DGeOa9TdMGmdVTQ1iYxlwQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fm2Hd6+3QlMpbgyurRdht38FzCXmBkigj4smeI7XBFCxx2lpVnqj8U3Zk7ADJVXNa
	 1eghbadppzgZhkNqsXpvjbcs6HGdpAGRhWv+khQ3jxQoo6ZrU9G1/KBGxMhKb9Cu0B
	 ZDg0Up7w/Be8eWxY0DNJ+BPkZMQYVo6Bm9rUPG5u8XEUEq1cGN45HaS1qRF9m2zsG+
	 N/5hPE7WcmMkWFwgV/bO7SsRuA+aOc71HVaVgb5daE/4AcLC1yZxz9hiByWa9lIZM6
	 8ARSX5vZk6xhZNCjyWO4nHRML4MRZsexf4ekPp6A7RtrRuY8MMhgp2MJKolVht5isg
	 PisF/UwFgW5sQ==
Message-ID: <sashiko-outbox-278259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: fotg210-udc: fix recursive locking on
 CLEAR_FEATURE(ENDPOINT_HALT)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218164816.3544490-1-sashal@kernel.org>
References: <20261218164816.3544490-1-sashal@kernel.org>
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
Date: Fri, 18 Dec 2026 17:04:30 +0000

> fotg210_irq() calls fotg210_setup_packet() with fotg210->lock held. For
> CLEAR_FEATURE(ENDPOINT_HALT) on an endpoint that was halted with
> usb_ep_set_halt(), fotg210_clear_feature() calls
> fotg210_set_halt_and_wedge(), which takes fotg210->lock again. Lockdep
> reports recursive locking, and SMP or PREEMPT_RT kernels deadlock in the
> interrupt handler.
>=20
> Move the body of fotg210_set_halt_and_wedge() into an unlocked helper
> and call that from fotg210_clear_feature().
>=20
> Found with slockdep.
>=20
> Fixes: b84a8dee23fd ("usb: gadget: add Faraday fotg210_udc driver")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218164816.3544=
490-1-sashal@kernel.org?part=3D1
