Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798819140;
	b=IszVRw8qbv8AkOXJlLIOKIysQxUcDcWvl9KIUOo5OeDzTPNvBqCjn4PXLSX0D3yFSHdc
	 fxeSvJLcJTxDf3NG1sJq2YV0L9zBFaoMp3az2huE+lBTQZocEtNs8DuJgLzUqlHB+kpHT
	 uqkIKU215azhfUpaV4LlvfvjGcNKpKfwMm1UNaGZ95W8hQewwhQRDnW6b3dFHUPFyXCqt
	 06HM9OY5FzlWfMxut7uD22FDLinZpfB6g3JqDVPi34jlEonMzz4qQGh6eKbZIdy2JTG5j
	 KCgUb6OrZQXFOzbo0fmYEJmVCC23BwuDxlWlkF+pPpTq1YnUxAemeY0ER0zLCQhr5rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798819140;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9di+Uz+YOPWzI8iCRa/QD3wYrPKy+GhEiP6tNQStSqg=;
	b=JI031T4CGYdxJHrwc5qAKl5I9pr1wDhEBSL3J9cOzCNvsyb9rgdX/qXjPH0p0YLjPAjF
	 r6sY7l/5us0TNi469zvnxPTHiVLNW4HX+9l2MfghVtHZjyi2hpteqrjfRDudv/Cm6Sahu
	 4DfY6EKZnfx2h4QywCVkgVxnNz4jW2YmiGctz6lObBTyvaZ4iMge99tQFne86SrhXynS8
	 YJLFeMHY/Rg9oYDlVyigX8UjTzrJjz3jOrcC9KhpLt+3ljq4xQ20JA6VRjHB0+8OYRzZG
	 9AKS/yqZONJ6pGRTZcqnwIgcDjxHMkcudEhZqNzWbyTGmwrAXy11/P6oPPuVpW6g/Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZC2KUpB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB71606A31F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 15:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZC2KUpB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E95DF1F000C4;
	Fri,  1 Jan 2027 15:58:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798819140;
	bh=9di+Uz+YOPWzI8iCRa/QD3wYrPKy+GhEiP6tNQStSqg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cZC2KUpBX5vKqUSwDNh16+oKLciEU9eJOxKX01DNpuE+6rJt41W300OpGkDGbDHm9
	 TiGuV5dJCs0KfFEGq0cnhWXnzC75dnXGTXgxgAdNkjgxRkgRBX0n7srrdSQPjw0eEJ
	 E8ir05PQ5uHVkextz+ro5cq6gjKMVoMhDiprLPyU8ecEg1v4GwNU7WTIB12tSbLIET
	 8ki3+dL/YiowgSdlo1BV3It2PAsH+uHxBwsfS9Wy1rJPr+6hyUD0NZcOz4QW17gWZB
	 373SbSDJwp5dUjo+a940cShP5G5FM6n/Bii+BKp2VwDf78xsEp+dmP3jTw0DJz0Buy
	 kBiLkxsSZf+Mg==
Message-ID: <sashiko-outbox-294837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usbip: stub: fix device lock deadlock in
 tweak_set_configuration_cmd()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pei Wang" <wang-p23@mails.tsinghua.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20270101154720.5889-1-wang-p23@mails.tsinghua.edu.cn>
References: <20270101154720.5889-1-wang-p23@mails.tsinghua.edu.cn>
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
Date: Fri, 01 Jan 2027 15:58:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usbip: stub_complete() drops -ENOENT from
  tweak_set_configuration_cmd()
--

commit aa59fa72afa9f4c34a1ba33d927b7563def927e5
Author: Pei Wang <wang-p23@mails.tsinghua.edu.cn>

usbip: stub: fix device lock deadlock in tweak_set_configuration_cmd()

This commit replaces usb_lock_device() with usb_lock_device_for_reset()
in tweak_set_configuration_cmd() to avoid a deadlock with
stub_disconnect(), and propagates negative set-configuration errors from
tweak_special_requests() to stub_complete().

> diff --git a/drivers/usb/usbip/stub_rx.c b/drivers/usb/usbip/stub_rx.c
> index 0ccc05b76c5ab..e1dd4d0f8cadd 100644
> --- a/drivers/usb/usbip/stub_rx.c
> +++ b/drivers/usb/usbip/stub_rx.c

[ ... ]

> @@ -199,6 +202,9 @@ static int tweak_special_requests(struct urb *urb)
>  		return 0;
>  	}
> =20
> +	if (err < 0 && is_set_configuration_cmd(urb))
> +		return err;
> +
>  	return !err;
>  }
> =20
> @@ -626,11 +632,11 @@ static void stub_recv_cmd_submit(struct stub_device=
 *sdev,
>  			}
>  		} else {
>  			/*
> -			 * An identical URB was already submitted in
> -			 * tweak_special_requests(). Skip submitting this URB to not
> -			 * duplicate the request.
> +			 * The request was already handled or failed in
> +			 * tweak_special_requests(). Skip submitting this URB
> +			 * and complete it with the resulting status.
>  			 */
> -			priv->urbs[i]->status =3D 0;
> +			priv->urbs[i]->status =3D is_tweaked < 0 ? is_tweaked : 0;
>  			stub_complete(priv->urbs[i]);
>  		}
>  	}

[Severity: Medium]
Can this drop the completion and strand priv when usb_set_configuration()
returns -ENOENT?

usb_set_configuration() can return -ENOENT via usb_control_msg_send()
when ep0 is disabled in usb_hcd_link_urb_to_ep().  Propagating that
status directly into stub_complete() hits the teardown early return:

drivers/usb/usbip/stub_tx.c:stub_complete() {
    ...
	case -ENOENT:
		dev_info(&urb->dev->dev,
			 "stopped by a call to usb_kill_urb() because of cleaning up a virtual c=
onnection\n");
		return;
    ...
}

Because stub_complete() returns before moving priv from sdev->priv_init
to sdev->priv_tx, no reply is sent and the client's request hangs until
timeout, stranding priv and its buffers until connection shutdown.

A later unlink request also goes unanswered because
stub_recv_cmd_unlink() calls usb_unlink_urb() on the unsubmitted urb,
which returns -EIDRM without invoking stub_complete().

Translating -ENOENT to another error status before calling
stub_complete() would avoid triggering the usb_kill_urb() path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101154720.5889=
-1-wang-p23@mails.tsinghua.edu.cn?part=3D1
