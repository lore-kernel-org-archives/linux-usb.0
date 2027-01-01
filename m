Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764405;
	b=SrHpUiBfEjkBoSSBXWdsCbFci5UkfFD0YMV3ygBEMAk3uMbREX0c5xrD1KzWe9KM1aAi
	 uCHIAhwl5fFMc4ZIOoilVRrZDtRbjr6TCber1xDKIM60zlF233leMyvphyrhm2wKILPSs
	 i2jG6HgQgivr21zvuc5PrReEHFzvZzJwpPKyxwFi4gIffs57+WUsTBs88nPLA3Aqu2RL6
	 opCmSwV5nQ9T3UokJcqnD7tpMG3cH446T/RMEztCWft92MiobVOOiheTS5r05VRN1h/Yw
	 3gZ4iJ1NtS9762Gvd/VV1fQ+8caKP45kLZqpNqKnl2cxB0kpTVXQOFkdAPLVbWxDzSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764405;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fiQPt/vIbPbqnObZ4MH6z0nZHiVzCtjsuF3Wf4t3f1M=;
	b=5n2SZfnc77/086shfAARt4q3GESm4qIFQ6rdr38ch2p5X1J18d5igsA1RoDMyhn1GfTz
	 rhHnO6tqaDTfGQ8SjtpWOvaGZbzc6Eg0k3GZEi/KjDmqN9a+uawY8Mx2I8kWXClmYJuTK
	 1d5o0nTNvmfliEAw1XRW96yQqfzz5zK5vOdsJSucv/yqSxC5vY3LtFpj7gUzq2VBgCQsS
	 p46vu6ylx12QhvVFEJi+vESJpsrgkovpkBokaAS6gDkFKhCEUTOjEyfGsFIsDqjSSg1PP
	 keik6JG+pjkB7Rh24zaCzhlLc/d5pjOuQZ7N7g4dl83mgn99d+fmVaoZu8vUYE59YfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b7/Cut3W";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA03606A68A
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 00:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7/Cut3W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4EA61F000D4;
	Fri,  1 Jan 2027 00:46:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764404;
	bh=fiQPt/vIbPbqnObZ4MH6z0nZHiVzCtjsuF3Wf4t3f1M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b7/Cut3WCl5tYIcR1iVLTVA7fypSbGGfA5ByAnDlKWz2FjSRU/i5WC3EwPukPudvx
	 IVNat/btTFTFTOCbv67INgTl+bfkSBcGEkM+dhkHKkpOXIoV20ZeydcE6uDVGLeHVa
	 8KG6tAsI3faQThRBSO5QYAJqAYR3SO6d34h7oLs+VMfKh60UkfQnecX5wd9QFQhZ9O
	 OgThX6T5hC3w54iFtcvaEHVoTi2O61WRuBfzUO33d0p+k59kESk7ahVbN4jx9U5if4
	 mCHpWpqpPaGyLMtaiXk2N4os2bbMchv9nyuNQf5bqtlgDdMBzMlXJ6bHKDQ5c/XjGW
	 50rvoaU6URs7A==
Message-ID: <sashiko-outbox-294404@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] thunderbolt: stream: keep the stream alive for lockless
 validity checks
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?T3JrdW4gRW1pbiBTYXLEsQ==?= <sariorkunemin@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20270101-thunderbolt-stream-lockless-valid-v1-1-1c8cab5a6db7@gmail.com>
References: <20270101-thunderbolt-stream-lockless-valid-v1-1-1c8cab5a6db7@gmail.com>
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
Date: Fri, 01 Jan 2027 00:46:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] thunderbolt: O(N) synchronize_rcu() stalls in
  tbstream_dev_detach_stream()
- [Low] thunderbolt: stream: missing __rcu and RCU accessors for
  sdev->stream
--

commit 45f098681e54edce3bfb4701ff021387a49ccd0c
Author: Orkun Emin Sar=C4=B1 <sariorkunemin@gmail.com>

thunderbolt: stream: keep the stream alive for lockless validity checks

This commit protects lockless sdev->stream reads in tbstream_dev_valid()
with rcu_read_lock() and waits for an RCU grace period in
tbstream_dev_detach_stream() before dropping the stream reference.

> diff --git a/drivers/thunderbolt/stream.c b/drivers/thunderbolt/stream.c
> index fb6d25694c20a..89b3afab45bf2 100644
> --- a/drivers/thunderbolt/stream.c
> +++ b/drivers/thunderbolt/stream.c

[ ... ]

> @@ -431,11 +432,22 @@ static inline struct tbstream_dev *to_tbstream_dev(=
struct miscdevice *misc)
>  	return container_of(misc, struct tbstream_dev, misc);
>  }
> =20
> +/*
> + * Can be called without sdev->lock (from wait conditions and the busy
> + * poll loop). tbstream_dev_detach_stream() waits for an RCU grace period
> + * before dropping its reference, so the stream stays valid here.
> + */
>  static inline int tbstream_dev_valid(const struct tbstream_dev *sdev)
>  {
> -	const struct tbstream *stream =3D sdev->stream;
> +	const struct tbstream *stream;
> +	bool valid;
> +
> +	rcu_read_lock();
> +	stream =3D READ_ONCE(sdev->stream);
> +	valid =3D tbstream_valid(stream);
> +	rcu_read_unlock();
> =20
> -	if (!tbstream_valid(stream))
> +	if (!valid)
>  		return -ENXIO;
>  	if (!sdev->in_hopid_alloc || !sdev->out_hopid_alloc)
>  		return -EINVAL;

[Severity: Low]
Should sdev->stream be annotated with __rcu and accessed with the standard
RCU helpers instead of READ_ONCE()/WRITE_ONCE()?

Using WRITE_ONCE() in tbstream_dev_attach_stream() omits the explicit
release barrier of rcu_assign_pointer() when publishing stream, and
omitting __rcu with rcu_dereference()/RCU_INIT_POINTER() bypasses sparse
checks and RCU lockdep verification across sdev->stream accesses.

[ ... ]

> @@ -1739,6 +1751,8 @@ static void tbstream_dev_detach_stream(struct tbstr=
eam_dev *sdev)
>  	service_update_properties(stream->svc, name, 0, 0);
>  	tb_service_properties_changed(stream->svc);
> =20
> +	/* Wait for lockless tbstream_dev_valid() callers */
> +	synchronize_rcu();
>  	tbstream_put(stream);
> =20
>  	/* Notify any task that the stream is not valid anymore */

[Severity: Medium]
Can calling synchronize_rcu() in tbstream_dev_detach_stream() cause O(N)
grace-period stalls during group teardown and delay hangup wakeups?

On service removal or XDomain unplug, tbstream_group_detach_stream() holds
sg->lock across sg->dev_list and calls tbstream_dev_detach_stream() for
every device.  Because sg->stream still pins the shared struct tbstream,
each iteration stalls under sg->lock for a redundant RCU grace period.

Placing synchronize_rcu() before wake_up_interruptible_poll() also delays
EPOLLHUP|EPOLLERR wakeups to blocked readers, writers, and pollers even
though sdev->stream is already NULL.

Waking sdev->wait right after clearing sdev->stream and waiting once per
struct tbstream (in tbstream_group_detach_stream() after detaching all
devices, or via call_rcu() on release) would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-thunderbol=
t-stream-lockless-valid-v1-1-1c8cab5a6db7@gmail.com?part=3D1
