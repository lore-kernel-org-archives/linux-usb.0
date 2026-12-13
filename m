Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797195611;
	b=xsyQssOLBq1xmuGVI5y2O3tmvbUImd9gx1t4eVidtTkKrbJ/zqsTlzFWcuA2LSeVsdwW
	 AJBtxlWTFqjUHa4DpZmCavercgaJwGyVsTxKIJ/HztvhPMdMT3PafO2Clq4qR4m2WUb0d
	 C87cZWrrd0d9MeyGjBGKaSbyd5zrrjolSB+QmkxRm75bWPsXKNXfEnPabB+5bvV/DF4ZM
	 HHGrSa+gPNyzyqPTwSQxGTbysNqE5M0Yl3D4gUQ+RkctydgSdDO8urc3zrTtMnl9atHE1
	 Vw7b2c7viYvv3GV1lA6lXmnO9CaeSxtqMqlEmfz0zJP7HZ+3w86DIqdHN0ZAhFGAWzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797195611;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fmXDljki5vjS23Y+LiXX/cDk4y2OMs5Iq4IUm/lxY/I=;
	b=ERUCfcZp8z+NtKlEG/edg6zvp7BCmjw0cVMH3HqLRshvGaSBcUMGgPrEZk3HtJ6IL36E
	 dJJkv6IunWbqaou6G+oBua/EZWGOZqEXvOUhbKt74utWRg/3oR8uYv6HLlCHWQ76qe43W
	 GTnPT9ruy1Ta/N42lglXLWhSm0h4LiH2QXqqABFTwFCaXXJw4aHS2TKmQsCnQINB9AeIb
	 Sgi30Vxoso67cm4hqN4mR3io1F6jziqtrFgUwbmdXPd8efpIhyxQE/A9JeWLNu7Frma3l
	 kb7UshPIcE5QzwL9rQtvsxwDZn8ocB9XwKVNIFcDPl+SBs+aK4ugva/l/kWzl6aotUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOM3eh6P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E049606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 21:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOM3eh6P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F88A1F00936;
	Sun, 13 Dec 2026 21:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797195611;
	bh=fmXDljki5vjS23Y+LiXX/cDk4y2OMs5Iq4IUm/lxY/I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HOM3eh6PITNWOrYS4Ze/kVpMfNrB+ThTGwCdVpB4H8YEokJwFkCIiK371wxDXqzSD
	 kQO2/DmDh4+J0agwClPutbaVh3UzBM68soqGa2uWrS1eR9WVyWz4yS82xEy1zF+sA5
	 PyahFNHlQNy+ehD8SWexGcSgZtOARQ1ijKffghfCIxKAnzSTFZZljBi6G2KN3xChex
	 oxbYW81xz0mt5s84GGmVVeiUGHChIk/3A/vy8GS0ilIFxvyvDbd1ywArS/HzMgU1Q5
	 3UaKClHVVRBaz+qukhKaO0Y0yhCcSZUUeBfF/GLAzK8d18TRVZH27I79ArbkrcVNkL
	 pX3NEhr2j2vnQ==
Message-ID: <sashiko-outbox-267259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [BUG] usb: gadget: f_tcm: use-after-free in
 uasp_status_data_cmpl() when the nexus is dropped
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruibo Lu" <dingiso.kernel@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261213204547.2723257-1-dingiso.kernel@gmail.com>
References: <20261213204547.2723257-1-dingiso.kernel@gmail.com>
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
Date: Sun, 13 Dec 2026 21:00:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: gadget: f_tcm: missing Signed-off-by trailer in commit
  message
- [High] usb: gadget: f_tcm: nexus-drop UAF remains unfixed in
  uasp_status_data_cmpl()
--

commit a7a2f8a3b1f3fe92c2eee845511191e6724c8710
Author: Ruibo Lu <dingiso.kernel@gmail.com>

> usb: gadget: f_tcm: use-after-free in uasp_status_data_cmpl() when the ne=
xus is dropped
>
> Hi Kernel Maintainers,
>
> I hit the following report while testing current upstream kernel:
>
> KASAN: use-after-free in uasp_status_data_cmpl
>
> on commit: 368c8aaaef5e (2026-12-12)
>
> Root cause: in the UASP_QUEUE_COMMAND case of uasp_status_data_cmpl(),
> the command cmd is freed by transport_generic_free_cmd() (f_tcm.c:733),
> and just after that cmd->req is used by usb_ep_queue() (f_tcm.c:736).
> cmd lives in the session's sess_cmd_map. If the nexus is dropped in
> between, tcm_usbg_drop_nexus() -> transport_free_session() frees
> sess_cmd_map, and the cmd->req read is a use-after-free.
>
> We found one similar fix, c39d0916da47 ("usb: gadget: f_tcm: keep port
> count until LUN teardown completes"), but it does not cover this: the
> command has already dropped its LUN reference at this point, so the LUN
> unlink does not wait for it, tpg_port_count drops to 0 and the nexus can
> be removed.
>
> This is a different path from the UDC-disconnect report [1], though both
> come from f_tcm not waiting for in-flight commands.
>
> Proposed fix (not yet a formal patch; happy to send a proper one if this
> looks right): take the request before the command is freed, as
> 9c655fa88d29 ("usb: gadget: f_tcm: put the overlapped command's request
> back on ep_cmd") does in usbg_cmd_work(). With it, the reproducer runs
> clean, even though sess_cmd_map is still freed inside the window. This wo=
uld
> be
>
> Fixes: a570559a4f27 ("usb: gadget: f_tcm: Allocate matching number of com=
mands to streams")

[Severity: High]
This patch is missing a Signed-off-by trailer, which is required for all
kernel patches.  When sending a formal version, the commit message should
also be rewritten as a standard changelog without the email greeting or
undefined [1] reference.

> diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/fun=
ction/f_tcm.c
> index 72acd2d998ec2..f50259d45ffc3 100644
> --- a/drivers/usb/gadget/function/f_tcm.c
> +++ b/drivers/usb/gadget/function/f_tcm.c

[ ... ]

> @@ -720,6 +721,12 @@ static void uasp_status_data_cmpl(struct usb_ep *ep,=
 struct usb_request *req)
> =20
>  		hash_del(&stream->node);
> =20
> +		/*
> +		 * Take the request before the command is freed; the command can
> +		 * be gone (or its slot reused) once it is released.
> +		 */
> +		cmd_req =3D cmd->req;
> +
>  		/*
>  		 * If no command submitted to target core here, just free the
>  		 * bitmap index. This is for the cases where f_tcm handles
> @@ -737,7 +744,7 @@ static void uasp_status_data_cmpl(struct usb_ep *ep, =
struct usb_request *req)
>  			transport_generic_free_cmd(&cmd->se_cmd, 0);
>  		}
> =20
> -		usb_ep_queue(fu->ep_cmd, cmd->req, GFP_ATOMIC);
> +		usb_ep_queue(fu->ep_cmd, cmd_req, GFP_ATOMIC);
>  		complete(&stream->cmd_completion);
>  		break;

[Severity: High]
Does moving cmd_req =3D cmd->req before freeing the command actually fix
the nexus-drop use-after-free?

Hoisting the read avoids a tag-slot reuse race after releasing the
command, but se_sess->sess_cmd_map and se_sess can already be freed
before uasp_status_data_cmpl() runs.  target_complete_ok_work() calls
transport_lun_remove_cmd() immediately after asynchronously queueing the
status or data request, so once the last LUN is unlinked and
tpg->tpg_port_count drops to 0, tcm_usbg_drop_nexus() tears down the
session without waiting for in-flight USB requests or session commands:

CPU0                                 CPU1
target_complete_ok_work()
  queue_status()
  transport_lun_remove_cmd()
...
tcm_usbg_drop_nexus()
  target_remove_session()
    transport_free_session()
      kvfree(se_sess->sess_cmd_map)
      kmem_cache_free(..., se_sess)
  tpg->tpg_nexus =3D NULL
                                     uasp_status_data_cmpl()
                                       cmd_req =3D cmd->req;
                                         <-- use-after-free
                                       transport_generic_free_cmd(...)

Besides the use-after-free on cmd, se_sess, and sess_tag_pool (and a NULL
pointer dereference on fu->tpg->tpg_nexus in the non-target-core branch),
uasp_prepare_status() sets stream->req_status->buf directly to
&cmd->sense_iu inside sess_cmd_map, so the UDC can still perform DMA on
freed memory while the status transfer is in flight.

To fix the nexus-drop race, tcm_usbg_drop_nexus() needs to stop and drain
active endpoints, tpg->workqueue, and in-flight session commands (and
clear tpg->tpg_nexus before freeing se_sess) prior to calling
target_remove_session().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213204547.2723=
257-1-dingiso.kernel@gmail.com?part=3D1
