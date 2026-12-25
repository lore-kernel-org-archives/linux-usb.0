Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798232632;
	b=SlHkhnnO+K2oYloiN/15Uavnzpkg1mLkWx3cZ+VPyKMCosxj3XJuFwj6gy//LWdjxPBJ
	 Ed0atP8t4ot0cYoMtrvZoDY/+lgK5tVlgAy1aLLM+BbODnoW9hzHVXAb6PJhfyDjRI6G1
	 RQxbk4tkBTM8aKlcszPqiyMEct3LjW3D9j1YrNYYjD3qyRfbwrkTvtoxtaCmA9tLJsMxs
	 Vcqq80DNsmZQHBOYvBS97spZjgGmbSKsRQ/1H2MUYwesxJycfL88pkPsjo+MjprPcfu5g
	 xtCtpXE/NnH6b/3hoRjNZXHqR2BlIy3yD+Q+JhZeZJCQlj/agbHz9m6oMVCXbij86Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798232632;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TDATSgAxSAk+q6oGahWVXlAeuRmkQuFQni4EsSgXOQI=;
	b=gOjgMApfDVFiv/oMNXtmoC1skOrEB2/BTBAxtUolOXh+K8a6hTP3T2BqkviNlcqIFcUl
	 9eJ8E4kFMHkyuPs3GgVXQcEBh/x96WxWsSZZ977XEkxHGWsB7VrCayyGdDAqD9hwMGzcO
	 5PjoepRs25W4eb+TVyYwThhA2gWOcuWZUDJyTia8uMgxZH5eInLGlzY9qoXghJFKqCebl
	 y+2Fmoi7rUXhPZwejJ7v2MNQ3Zl64yo0vBlEmC5QNb2a9HZeRPqBHwFLj2BpL2NFa+Nfk
	 1LYvxcM2sVD7NBMFfqf5Z7XEVANk5p8T3KYPaBWo2qJa+1q414Ssz9gUWLv7dy4ThFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eu2oL+10;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14584606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 21:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eu2oL+10
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B4B31F000DA;
	Fri, 25 Dec 2026 21:03:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798232631;
	bh=TDATSgAxSAk+q6oGahWVXlAeuRmkQuFQni4EsSgXOQI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Eu2oL+10dzWXXpzsQ/FLuj1PxuQ4LeiLDaRW/uH0CMlVhoxFP6HKj8l/hDs+YjdEH
	 lee+QulpZhDZWSuIPDOJUuQT5GhLYSt5DF72b7jd+/AgYWgCa8u/P8QTI/GwmbDbqK
	 wtdUcNJ4xFsyHSxUqe8dty3mVQ1dq06vmLmXqauBGVU5yHW8j1N/VpNYqdtL8UTEcf
	 5LfvpnpvIiruyseK+aKd+fLaPKHUN/UuKSuVN3AsxPhbrljRxw1DFEebxkI4AsRJSD
	 RkUaZ0vjN/mexWoDKEk+/6UNMzfSuezK1LwKtmJcNrr9dH5Jwb0Gds5euZbvZYcu34
	 0ltA+KA6P09vQ==
Message-ID: <sashiko-outbox-288453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] usb: gadget: f_tcm: detach the tpg before freeing it
 on rmdir
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zein" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798231919.3157-2-zeroxjacks@gmail.com>
References: <1798221552.1609-1-zeroxjacks@gmail.com>
 <1798223150.9685-1-zeroxjacks@gmail.com>
 <1798228673.3800-2-zeroxjacks@gmail.com>
 <1798231919.3157-2-zeroxjacks@gmail.com>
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
Date: Fri, 25 Dec 2026 21:03:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: gadget: f_tcm: usbg_drop_tpg() detaches and drops nexus
  before draining work
- [Medium] usb: gadget: f_tcm: concurrent enable stores race on
  tpg->gadget_connect
--

commit 83f2595e0ea6d9fead213e6670ee5343dfcd0328
Author: Ibrahim Zein <zeroxjacks@gmail.com>

usb: gadget: f_tcm: detach the tpg before freeing it on rmdir

This commit calls usbg_detach() in usbg_drop_tpg() when
tpg->gadget_connect is set, so an enabled TPG is detached from the USB
gadget before configfs rmdir frees it.

> diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/fun=
ction/f_tcm.c
> index 3af28419a8bca..692992cf8469c 100644
> --- a/drivers/usb/gadget/function/f_tcm.c
> +++ b/drivers/usb/gadget/function/f_tcm.c

[ ... ]

> @@ -1756,6 +1757,24 @@ static void usbg_drop_tpg(struct se_portal_group *=
se_tpg)
>  	unsigned i;
>  	struct f_tcm_opts *opts;
> =20
> +	/*
> +	 * A tpg can be dropped while the gadget is still bound: rmdir never
> +	 * goes through fabric_enable_tpg(), so nothing else detaches first and
> +	 * the command paths keep dereferencing fu->tpg after this function
> +	 * frees it.  Detaching unbinds the whole composite gadget, not just
> +	 * this function.
> +	 *
> +	 * The flag is read with READ_ONCE() because usbg_enable_tpg() writes it
> +	 * outside dep_lock; a store cannot be in flight here, since
> +	 * configfs_rmdir() holds frag->frag_sem for write while the enable
> +	 * store takes it for read.  The check matters on the legacy g_target
> +	 * path, whose unregister callback is usb_composite_unregister(): unlike
> +	 * unregister_gadget() it has no already-unbound guard, and a second
> +	 * driver_unregister() uses a freed driver_private.
> +	 */
> +	if (READ_ONCE(tpg->gadget_connect))
> +		usbg_detach(tpg);

[Severity: Medium]
Can concurrent writes to the enable attribute leave tpg->gadget_connect
at 0 while the gadget is still attachable, causing usbg_drop_tpg() to
skip usbg_detach()?

configfs_rmdir() excludes concurrent stores, but separate open file
descriptors on the enable attribute can run
target_fabric_tpg_base_enable_store() concurrently because
flush_write_buffer() only takes frag->frag_sem for read and
configfs_write_iter() only locks the per-file buffer->mutex.  Neither
target_fabric_tpg_base_enable_store() nor usbg_enable_tpg() holds a
lock across attach/detach and the plain store to tpg->gadget_connect:

CPU0 (write 0, fd1)      CPU1 (write 0, fd2)      CPU2 (write 1, fd3)
usbg_enable_tpg(false)
  usbg_detach(tpg)
                         usbg_enable_tpg(false)
                           usbg_detach(tpg)
                           gadget_connect =3D 0
                         se_tpg->enabled =3D false
                                                  usbg_enable_tpg(true)
                                                    usbg_attach(tpg)
                                                    gadget_connect =3D 1
                                                  se_tpg->enabled =3D true
  gadget_connect =3D 0  <-- overwrites 1 while opts->can_attach is true

A later UDC bind succeeds while tpg->gadget_connect stays 0, so rmdir
skips usbg_detach() and frees tpg while the gadget is bound, triggering
the fu->tpg use-after-free this patch aims to fix.  Note also that
READ_ONCE(tpg->gadget_connect) is not paired with WRITE_ONCE() in
usbg_enable_tpg().  Serializing usbg_enable_tpg() under a mutex such as
tpg->tpg_mutex would prevent this race.

> +
>  	tcm_usbg_drop_nexus(tpg);
>  	core_tpg_deregister(se_tpg);
>  	destroy_workqueue(tpg->workqueue);

[Severity: Medium]
Does calling usbg_detach() before destroy_workqueue(tpg->workqueue)
leave in-flight commands dereferencing freed or cleared gadget state?

usbg_detach() runs tcm_unbind() -> tcm_cleanup_old_alt(), which frees
the USB requests and zeroes fu->flags without flushing tpg->workqueue
or waiting for active target commands.  On configfs,
configfs_composite_unbind() also clears cdev->gadget; on legacy
g_target, guas_unbind() calls usb_put_function() and frees struct f_uas
while cmd->fu still points to it:

CPU0 (rmdir)                      kworker / target core
usbg_drop_tpg()
  usbg_detach()
    tcm_unbind()
      tcm_cleanup_old_alt()
        free requests; fu->flags =3D 0
                                  usbg_send_status_response()
                                    uasp_prepare_status()
                                      stream->req_status->is_last =3D 1
                                        <-- NULL pointer dereference
  tcm_usbg_drop_nexus()
    target_remove_session()
      kvfree(se_sess->sess_cmd_map)
                                  usbg_cmd_work()
                                    uses cmd (in sess_cmd_map)
                                      <-- use-after-free
  destroy_workqueue(tpg->workqueue)

Once fu->flags is cleared, even completing BOT commands fall into the
UASP branch in usbg_send_status_response() and dereference NULL
stream->req_status (and on legacy g_target, accessing cmd->fu is a
use-after-free).  In addition, tcm_usbg_drop_nexus() frees
se_sess->sess_cmd_map, which embeds the queued cmd->work items, before
destroy_workqueue(tpg->workqueue) drains them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798231919.3157-2-z=
eroxjacks@gmail.com?part=3D1
