Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376476;
	b=lhyIh9nq09wGDLwo+cLWyt6etr5plpnQJB8i5phfDPTjjMfhUShoscxDgWMx08Ysj2wF
	 RAVQLGotrSkH8wal1a7QG+RQZ2xuRyyWb5/yu7z1q9mX+n+63r6Ui4qSOqmzgE+nwKi59
	 XZxVex8Fy4TQxQyLvPk6gQQOQWz9gZokfELA+thpn1rOX5KHwyjPpURZ4BNrtXyHvY9Oo
	 UhRzjBXVnpqLef2FYLnvkXybEabr23PwpYnUQT2a2nufMyE1PM1EdswMqeMyhQ5U8chGd
	 YN84fnQFmJ/FCkcWsIgXjW7mI0rXw+7NLFuuWyPl7i/XNDDgd6oSGuT/Gnm1nkVCvog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376476;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NQP/wvr3Rrr8KppTgXqd4dJCiZU60srYMTT2D3KaGy8=;
	b=mAgmn4p3Zt2Llax55oz40f2C1TkdH1oefWo1TrINmO3dsJhrB5dEbyhvz6983XguzikV
	 SkTAJun/J15fQGUq2iVbnimSRTyZitsrA2YhmcX3uSCUObcfKbeI8MKUFINQE4e0swPaH
	 vcBRdzFT1l6QUy1+8yYtueSr29gFFbvGraGWbIFkwm2JnektHsvyKes3RAWNL48b3HRfP
	 UNIxldqn56Wx4mW2r4JvlK4Y2/kpx2rfyvf+mfcdXtKZlegt7WYN5jrdtmBLGct6CPrcV
	 v4oOl73mZf1NDvJ1hBHC5XELeoXAyTHU2kLF+g2w/vdR3p4DKIV3p0Zp/defgBGLI8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jgkx72k8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42008606A31A;
	Sun, 27 Dec 2026 13:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jgkx72k8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CD611F000DA;
	Sun, 27 Dec 2026 13:01:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798376475;
	bh=NQP/wvr3Rrr8KppTgXqd4dJCiZU60srYMTT2D3KaGy8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jgkx72k8GNViKDoyYRE2AxK1cVFEhmglWq1a7d6k4aumeJoKUwM+yrKs1tsh8Ldh6
	 fYS90c08vS5f6rCMHylLqmuJEuJadF7zOdgutamVJNnif16Nw08DRLzs4Nwy46Fejx
	 AbOrCMuwXgRo+cOBUFa+Stj0gUT5NiGmcNT9xfBk=
Date: Sun, 27 Dec 2026 11:16:15 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Taiqi Ding <yinshibai114@gmail.com>
Cc: Johan Hovold <johan@kernel.org>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+2f8a2038faa905b92ff6@syzkaller.appspotmail.com
Subject: Re: [PATCH] USB: serial: kobil_sct: wait for write URB completion
Message-ID: <2026122751-overarch-resolved-54e7@gregkh>
References: <179836402887.4604.10131501095307658037@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179836402887.4604.10131501095307658037@gmail.com>

On Sun, Dec 27, 2026 at 05:33:48PM +0800, Taiqi Ding wrote:
> kobil_write() submits port->interrupt_out_urb in a loop separated only
> by msleep(24) and returns immediately after submitting the final chunk,
> while kobil_write_int_callback() is an empty stub. In addition,
> priv->buf, priv->filled, priv->cur_pos, and port->interrupt_out_urb are
> not serialized across concurrent writers.
> 
> If the previous interrupt OUT URB is still active (for example, on a
> slow or NAKing device, when bInterval exceeds 24 ms, or across
> consecutive writes), kobil_write() overwrites the active transfer buffer
> and resubmits port->interrupt_out_urb, triggering the "URB submitted
> while active" warning in usb_submit_urb().
> 
> Serialize kobil_write() with a per-port mutex and synchronize each write
> URB with a completion signaled from kobil_write_int_callback(), bounded
> by KOBIL_TIMEOUT. On timeout, cancel the URB synchronously with
> usb_kill_urb() before returning. Propagate submission, timeout, and
> completion errors after resetting the APDU buffer, and avoid restarting
> port->interrupt_in_urb if the write was terminated due to close or
> disconnect.
> 
> Note that kobil_write() already sleeps via usb_kill_urb() and
> msleep(24); converting it to a fully asynchronous kfifo-backed write
> path is left as a separate change.
> 
> Reported-by: syzbot+2f8a2038faa905b92ff6@syzkaller.appspotmail.com
> Closes: https://lore.kernel.org/all/93f47100-892a-4cc2-ba5f-8c10e26dbf08@mail.kernel.org/T/

This is all with a fake device, right?  Does this ever happen on a real
device?

> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")

Not really, so there's no need for this.

> Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
> ---
> AI assistance: Antigravity/Gemini assisted with root-cause analysis,
> reproducing the active-URB warning in QEMU x86_64 with dummy_hcd and
> raw_gadget using the syzbot C reproducer, writing the fix and
> changelog, and verifying normal and stalled writes before and after
> the change.
> 
>  drivers/usb/serial/kobil_sct.c | 49 ++++++++++++++++++++++++++++++----
>  1 file changed, 44 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/usb/serial/kobil_sct.c b/drivers/usb/serial/kobil_sct.c
> index 4a622cf8e..568039571 100644
> --- a/drivers/usb/serial/kobil_sct.c
> +++ b/drivers/usb/serial/kobil_sct.c
> @@ -21,6 +21,8 @@
>  
>  #include <linux/kernel.h>
>  #include <linux/errno.h>
> +#include <linux/completion.h>
> +#include <linux/mutex.h>
>  #include <linux/slab.h>
>  #include <linux/tty.h>
>  #include <linux/tty_flip.h>
> @@ -101,6 +103,9 @@ static struct usb_serial_driver * const serial_drivers[] = {
>  };
>  
>  struct kobil_private {
> +	struct mutex write_lock; /* serializes buf and interrupt_out_urb */
> +	struct completion write_done;
> +	int write_status;

Why is status an issue here?

And as sashiko points out, there are loads of problems with this change.
Try running it on a real device please before submitting this again.

thanks,

greg k-h
