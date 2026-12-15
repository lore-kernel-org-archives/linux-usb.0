Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357087;
	b=zEiwmGxPiCf/IwcNt4jvvYFTPvxkkWE1MjjnvH7JpsxgqVpjl2iVntTyxePGWAtipZAl
	 vfazm0M9iY61okWhbm4nL0ZyiCKFSQKvdyIwcaBQNWZgzOEnvXOUSC8K0rFyghcuibbew
	 eYgayeBHdQvqWb5TddVlsuD4XyXRyoavlliki6ki9NJ+SrYQJCQxHVxEvsw7wRfjC0qW3
	 ywRsPN2PLtYz2IWDVKm0L5TMHvNbz9EoGUv63kiA+hEMNhWJlAVtQidyKMLRQn1ZwqbjH
	 E0idU2/Ude/zUrHv1R5Tjc/gokvYxu6bGSJ0SIVWk5EwjEGTqf/duFm7lJG2kjsKTTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357087;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SWOjF+aBIFE4HvFhYZqkulmPFDBNhBa6AAXMqXweymY=;
	b=3PBo2NtkHALTP2NABarqOU5hNFTZMw3O4KUkSYbHu+PfHhPkGWrV98AtE+QtpPua05vH
	 st5WcSLRWFTqXMfd+Twbo8e0LrtUTFNhL12Qlld7W+aO/n6aSQDEoaOH2z4gTNYTU1NAb
	 j7IR3dsCeY28TPgO3bsmoN2OzXog1qmPIYvLxJQQdDd3VqSRLOrkuN9O6EKVBAw1yyW6M
	 MwSUTNnOewWhO4ci2qXGvEkW75i4eDLGJcXh94iC6coX67OMcD+y3bGUxJb59DpTDf8uz
	 Twb9t2pffWQv+DoSFAtAl10A5HQrWL5JhD7+q+GBXLlGs9Ra3bs4Lz1QR8MiQjInT4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rx91Xbov;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09704606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 17:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rx91Xbov
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 336B61F00936;
	Tue, 15 Dec 2026 17:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357086;
	bh=SWOjF+aBIFE4HvFhYZqkulmPFDBNhBa6AAXMqXweymY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rx91XbovekLJPPSJzw9OV0xwkdcpqHp2o3mDLIiiSW6guLucLLPbC72j7xp1jAGFT
	 +MQHs8nrfZau5TkBMu5fpsSB1tQtEFxn288+46cjCq/I16mBvmXhI1WV0K6nYk4hD9
	 Pw5SvQNBhJVN/uvOlp0G/yzUjDEp36xQngZDI40KVVsMno1E+0aKZu1sBpmnxwkrKv
	 q9d6zNcFbBB097Fb/p5XMaBpUB/sGpojtAgdKIniRgVUVulQ2Nx/DKmMQf3kMCn0dP
	 DwOWpR0kOruVXJxcr0jlgYXxn6YSGgG+oCUwOHeElh/WKcsQf55pGCaTKb6wGv4BLJ
	 wqAfh9pjty+zQ==
Message-ID: <sashiko-outbox-271185@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] thunderbolt: icm: Keep the domain powered while an
 event is handled
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEplcmxla2U=?= <andre@nadox.se>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215-icm-rpm-v1-1-1d8cea17ed08@nadox.se>
References: <20261215-icm-rpm-v1-1-1d8cea17ed08@nadox.se>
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
Date: Tue, 15 Dec 2026 17:51:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] thunderbolt: icm: stale pre-suspend events replayed after
  icm_complete()
- [Low] thunderbolt: icm: missing Fixes trailer for runtime PM bug fix
--

commit 50397250828eeb68e2d61b53e25409fc04a5f2b0
Author: Andr=C3=A9 Jerleke <andre@nadox.se>

> thunderbolt: icm: Keep the domain powered while an event is handled
>
> icm_handle_notification() runs from the domain workqueue and sends
> requests to the ICM, for example icm_ar_get_route() when a device is
> connected. It doesn't hold a runtime PM reference, and
> icm_fr_device_connected() only takes one for the parent switch after
> get_route() has returned. So the NHI can runtime suspend while that
> request is still queued. tb_domain_runtime_suspend() then calls
> tb_ctl_stop() with the request in the queue:
>
>   thunderbolt 0000:07:00.0: dangling request in request_queue
>   WARNING: drivers/thunderbolt/ctl.c:760 at tb_ctl_stop+0x64/0xe0
>   Workqueue: pm pm_runtime_work
>    tb_domain_runtime_suspend
>    nhi_runtime_suspend
>
> and when the request times out:
>
>   list_del corruption. prev->next should be ffff88c0843f1468, but was fff=
f88c08c1b95c8. (prev=3Dffff88c08c1b95c8)
>   Workqueue: thunderbolt0 icm_handle_notification [thunderbolt]
>    tb_cfg_request_dequeue
>    tb_cfg_request_sync
>    icm_request
>    icm_ar_get_route
>    icm_fr_device_connected
>    icm_handle_notification
>
> The software connection manager already holds the domain in
> tb_handle_hotplug(). Do the same in icm_handle_notification().
>
> Seen once on a ThinkPad X1 Carbon Gen 6 (Alpine Ridge) with a ThinkPad
> Thunderbolt 3 Dock, when the dock was plugged in right after resume
> from S3.
>
> To reproduce it, I added a test-only 3 s delay after the first request
> of each ICM event was queued, set the NHI autosuspend delay to 100 ms,
> and plugged the dock in after everything had runtime suspended. The
> NHI resume takes about 1.4 s, so the delay keeps the request queued
> after the resume is done. Without this patch I got the warning and the
> list corruption in 3 of 5 tries. With it, the control channel stayed
> running in both of my 2 tries. Two tries isn't much, so please take
> that part as a hint, not as proof.
>
> I worked this out together with an AI assistant, Claude Code. It was
> used for debugging, for reading the logs, and for writing the patch and
> this text. I made the decisions, reviewed the code myself, and tested it
> on my laptop.
>
> Signed-off-by: Andr=C3=A9 Jerleke <andre@nadox.se>

[Severity: Low]
This fixes a runtime PM race in the ICM event path.  Should it include:

  Fixes: 2d8ff0b586fb ("thunderbolt: Add support for runtime PM")

> diff --git a/drivers/thunderbolt/icm.c b/drivers/thunderbolt/icm.c
> index 3237ac54b684c..250dd521571e2 100644
> --- a/drivers/thunderbolt/icm.c
> +++ b/drivers/thunderbolt/icm.c
> @@ -1755,6 +1755,13 @@ static void icm_handle_notification(struct work_st=
ruct *work)
>  	struct tb *tb =3D n->tb;
>  	struct icm *icm =3D tb_priv(tb);
> =20
> +	/*
> +	 * Keep the domain powered while the event is handled. The
> +	 * handlers send requests to the ICM, and runtime suspend stops
> +	 * the control channel under them.
> +	 */
> +	pm_runtime_get_sync(&tb->dev);
> +
>  	mutex_lock(&tb->lock);

[Severity: Medium]
Can calling pm_runtime_get_sync() here replay a stale pre-suspend ICM
notification after icm_complete() has already reset the domain state?

icm_handle_event() queues n->work onto tb->wq without taking a runtime PM
reference, and tb_domain_runtime_suspend() stops the control channel
without flushing tb->wq.  A notification queued just before runtime
suspend can therefore still be pending when the NHI suspends:

CPU0                                CPU1
icm_handle_event()
  queue_work(tb->wq, &n->work)
                                    nhi_runtime_suspend()
                                      tb_domain_runtime_suspend()
                                        icm_runtime_suspend()
                                        tb_ctl_stop(tb->ctl)
icm_handle_notification()
  pm_runtime_get_sync(&tb->dev)
    tb_domain_runtime_resume()
      icm_complete()
        icm_veto_end(tb)
        icm_unplug_children(...)
        __icm_driver_ready(...)
  mutex_lock(&tb->lock)
  icm_icl_rtd3_veto()
    icm_veto_begin(tb)  <-- stale veto re-armed after resume

Previously, icm_icl_rtd3_veto() ran before the asynchronous
pm_runtime_get() triggered icm_complete() -> icm_veto_end(), so the stale
veto was cleared on resume.  With pm_runtime_get_sync() running first,
icm_veto_end() is a no-op and the stale event then calls icm_veto_begin(),
leaving icm->veto stuck true and blocking RTD3 if firmware no longer
vetoes after resume.

Stale ICM_EVENT_DEVICE_CONNECTED or ICM_EVENT_XDOMAIN_CONNECTED events
similarly run after icm_complete() -> icm_unplug_children(), which can
clear is_unplugged on devices removed during suspend.

Taking the runtime PM reference in icm_handle_event() before queuing the
work item (or dropping events queued before suspend) would avoid
replaying them after icm_complete().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-icm-rpm-v1=
-1-1d8cea17ed08@nadox.se?part=3D1
