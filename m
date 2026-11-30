Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045563;
	b=lObq2Lw3iSqobr3CWSmbAl/uOLVhDTUhOQA6Uz81fvBRcx9JHDmy+z189rAPoAxWXAro
	 WQ5/2tLh0fL8YGRXGJeqjnp/3e8N1K/DiLDq8iuEaR+3lGRQv88up/9SEBiObh5OiGI/m
	 E3BDFH6fdYv6XlH9NJ4zGmI9F3v+iKXbgJ7YWPhEtTrL9u/OGb20p2v6rZSP019WsbwH7
	 8dS6NjlysmB4VD1KGCcixZ3TIUbDCIUxJdMJLojgrm+amf8sB4n0+w7py35LfWPZxDL2L
	 QwqavVc7xLnncfrQGG+8n86A3I9SrFgB4HsjncC4iyNFXoXKtl28xSuRxK1KujfmWaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045563;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7sVhzEjYG+C4W5PMZHKN4dLR2c0H4N21gdEeKRvmUgc=;
	b=GDIIzkN07QWviXpgpBz6WXGVBkpOXHta+vdq3tgASVM6CVfoa0jw0cz24kQLYqCWDosi
	 M+Jw3NKLc91B+Zp37URz2u0vExzr2EZGTAYTXXF2d7Z0fluqvaeBIgNeXd29jjOCG1OTj
	 kz2cgFUAL5v2AKloLhTrW8KZqmJUt0lv2Acl/SW3FfJEfGyBZ5167H+Up95zFDg0AWOU5
	 dzp9isLGosbMSFHtKZaCURqgZHueRZNaZNGslNe6WAAJ3xiJkWr2Owr2WRADOpwiRqCZr
	 WxaXyahT0MjLHKQ9IOiiqDC3ZfJkQFJan70U/VeSSkpT4r0Q7jQu0s6fTb0D9KbqZEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=brBtha77;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F24606A320;
	Mon, 30 Nov 2026 13:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04F24606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=brBtha77
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796045563; x=1827581563;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=7sVhzEjYG+C4W5PMZHKN4dLR2c0H4N21gdEeKRvmUgc=;
  b=brBtha77fA4Yx50q7fqZjEt4J8LQUlobomsJDhViMA7GWhwZyB57jGEj
   MVRIfFMP62bZ6KjdffVH58Rf5A5b65iaZCyG7MWa/Ob42Ag//tFqQ+qx6
   14J4+f5ql/yDN3f3VnXqyeoNrmhf3lglRfy6/TlepEqxCOZQspR/UCRsZ
   ylfbOZv2B1cJfm+3sqWikjSPEX2BWg+9WLP1EKquZFxJhmB8h9Wiyg4ap
   ndZqnA9GF4Xj3QHXbr+Z2c7qQwOLHXFXFEgMs2RFzSWKgGgkd1LfkAfVz
   PBd64TRhTpJWSgun3ezJo0pRN6KUDMZdVYUE/sgcfUPJxc3zVwIlOsRqI
   w==;
X-CSE-ConnectionGUID: mBC6rTNBQJSNOCx+koGuuQ==
X-CSE-MsgGUID: s9K3gjyHQOaiA7BCoPqkgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4896074"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4896074"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 05:32:42 -0800
X-CSE-ConnectionGUID: GInyfcdvRP2UeSlWp6BgRA==
X-CSE-MsgGUID: TXU8XdLDS9mfLUA2Zb3Www==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="14693059"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa011.fm.intel.com with ESMTP; 30 Nov 2026 05:32:41 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 1CD1999; Mon, 30 Nov 2026 14:32:40 +0100 (CET)
Date: Mon, 30 Nov 2026 14:32:40 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Lee Youngjoon <getfeus@gmail.com>
Cc: Pengyu Luo <mitltlatltl@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 2/2] usb: typec: ucsi: gaokun: Defer missing USB
 events per connector
Message-ID: <aw16-NmvMODVHYbQ@black.igk.intel.com>
References: <CA+m4KrA14J-3ovbau1EGjvwc1R4Maya3wzqD+n-_khotDhcRFQ@mail.gmail.com>
 <CA+m4KrBqx-_TmWWcoGrYVpGwspxkxWXZ8eOmrT4kfHZECN117A@mail.gmail.com>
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
In-Reply-To: <CA+m4KrBqx-_TmWWcoGrYVpGwspxkxWXZ8eOmrT4kfHZECN117A@mail.gmail.com>

On Thu, Nov 26, 2026 at 01:32:03AM -0600, Lee Youngjoon wrote:
> The EC IRQ thread dispatches both connector and USB events through a
> blocking notifier. Waiting in the connector callback holds up the IRQ
> thread that would deliver the USB event. The first USB event also
> completes every port's wait, and those completions are never rearmed.
> 
> Schedule the existing two-second fallback on a freezable workqueue and
> return from the notifier. Track each connector independently. A USB
> update cancels only the matching fallback. A newer connector change
> moves its deadline even if the older worker is already running.
> 
> Serialize mode updates and acknowledgments from the two paths. Stop
> notifications and drain per-port work before unregistering UCSI.
> 
> Fixes: 00327d7f2c8c ("usb: typec: ucsi: add Huawei Matebook E Go ucsi driver")
> Signed-off-by: Lee Youngjoon <getfeus@gmail.com>

This needs CC stable as well.

Thanks,

> ---
>  drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 99 ++++++++++++---------
>  1 file changed, 58 insertions(+), 41 deletions(-)
> 
> diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> index d4c66de48..9b51b60b2 100644
> --- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> +++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> @@ -8,9 +8,10 @@
>  #include <drm/bridge/aux-bridge.h>
>  #include <linux/auxiliary_bus.h>
>  #include <linux/bitops.h>
> -#include <linux/completion.h>
>  #include <linux/container_of.h>
> +#include <linux/jiffies.h>
>  #include <linux/module.h>
> +#include <linux/mutex.h>
>  #include <linux/notifier.h>
>  #include <linux/of.h>
>  #include <linux/platform_data/huawei-gaokun-ec.h>
> @@ -19,13 +20,15 @@
>  #include <linux/usb/typec_altmode.h>
>  #include <linux/usb/typec_dp.h>
>  #include <linux/usb/typec_mux.h>
> -#include <linux/workqueue_types.h>
> +#include <linux/workqueue.h>
> 
>  #include "ucsi.h"
> 
>  #define EC_EVENT_UCSI	0x21
>  #define EC_EVENT_USB	0x22
> 
> +#define USB_EVENT_TIMEOUT	(2 * HZ)
> +
>  #define GAOKUN_CCX_MASK		GENMASK(1, 0)
>  #define GAOKUN_MUX_MASK		GENMASK(3, 2)
> 
> @@ -77,7 +80,9 @@ struct gaokun_ucsi_reg {
>  } __packed;
> 
>  struct gaokun_ucsi_port {
> -	struct completion usb_ack;
> +	struct delayed_work usb_fallback;
> +	unsigned long usb_fallback_deadline;
> +	bool usb_fallback_pending;
>  	spinlock_t lock; /* serializing port resource access */
> 
>  	struct gaokun_ucsi *ucsi;
> @@ -102,6 +107,7 @@ struct gaokun_ucsi {
>  	struct gaokun_ucsi_port *ports;
>  	struct device *dev;
>  	struct delayed_work work;
> +	struct mutex usb_lock; /* serialize EC mode and PAN operations */
>  	struct notifier_block nb;
>  	u16 version;
>  	u8 num_ports;
> @@ -330,56 +336,63 @@ static void gaokun_ucsi_handle_usb_mode(struct
> gaokun_ucsi_port *port)
>  	gaokun_ec_ucsi_pan_ack(uec->ec, port->idx);
>  }
> 
> -static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec, int expected)
> +static void gaokun_ucsi_usb_event(struct gaokun_ucsi *uec)
>  {
> +	struct gaokun_ucsi_port *port;
>  	int num;
> 
> -	if (!uec->ucsi->connector) { /* slow to register */
> -		dev_err_ratelimited(uec->dev, "ucsi connector is not initialized yet\n");
> +	guard(mutex)(&uec->usb_lock);
> +	if (!READ_ONCE(uec->ucsi->connector))
>  		return;
> -	}
> 
> -	num = gaokun_ucsi_refresh(uec, expected);
> -	if (!num && expected == GAOKUN_UCSI_NO_PORT_UPDATE)
> +	num = gaokun_ucsi_refresh(uec, GAOKUN_UCSI_NO_PORT_UPDATE);
> +	if (!num)
>  		gaokun_ec_ucsi_pan_ack(uec->ec, GAOKUN_UCSI_NO_PORT_UPDATE);
> -	else if (num > 0)
> -		gaokun_ucsi_handle_usb_mode(&uec->ports[num - 1]);
> +	if (num <= 0)
> +		return;
> +
> +	port = &uec->ports[num - 1];
> +	gaokun_ucsi_handle_usb_mode(port);
> +	port->usb_fallback_pending = false;
> +	cancel_delayed_work(&port->usb_fallback);
>  }
> 
> -/*
> - * When inserting, 2 UCSI events(connector change) are followed by USB events.
> - * If we received one USB event, that means USB events are not blocked, so we
> - * can complelte for all ports, and we should signal all events.
> - */
> -static void gaokun_ucsi_complete_usb_ack(struct gaokun_ucsi *uec)
> +static void gaokun_ucsi_usb_fallback(struct work_struct *work)
>  {
> -	struct gaokun_ucsi_port *port;
> -	int idx = 0;
> +	struct gaokun_ucsi_port *port =
> +		container_of(to_delayed_work(work), struct gaokun_ucsi_port, usb_fallback);
> +	struct gaokun_ucsi *uec = port->ucsi;
> +	unsigned long now;
> 
> -	while (idx < uec->num_ports) {
> -		port = &uec->ports[idx++];
> -		if (!completion_done(&port->usb_ack))
> -			complete_all(&port->usb_ack);
> +	guard(mutex)(&uec->usb_lock);
> +	if (!port->usb_fallback_pending || !READ_ONCE(uec->ucsi->connector))
> +		return;
> +
> +	/* A newer connector notification may have moved the deadline. */
> +	now = jiffies;
> +	if (time_before(now, port->usb_fallback_deadline)) {
> +		mod_delayed_work(system_freezable_wq, &port->usb_fallback,
> +				 port->usb_fallback_deadline - now);
> +		return;
>  	}
> +
> +	port->usb_fallback_pending = false;
> +	if (gaokun_ucsi_refresh(uec, port->idx) > 0)
> +		gaokun_ucsi_handle_usb_mode(port);
>  }
> 
> -/*
> - * USB event is necessary for enabling altmode, the event should follow
> - * UCSI event, if not after timeout(this notify may be disabled somehow),
> - * then force to enable altmode.
> - */
> -static void gaokun_ucsi_handle_no_usb_event(struct gaokun_ucsi *uec, int idx)
> +static void gaokun_ucsi_queue_usb_fallback(struct gaokun_ucsi *uec,
> unsigned int num)
>  {
>  	struct gaokun_ucsi_port *port;
> 
> -	if (idx < 0 || idx >= uec->num_ports)
> +	if (!num || num > uec->num_ports || !READ_ONCE(uec->ucsi->connector))
>  		return;
> 
> -	port = &uec->ports[idx];
> -	if (!wait_for_completion_timeout(&port->usb_ack, 2 * HZ)) {
> -		dev_warn(uec->dev, "No USB EVENT, triggered by UCSI EVENT");
> -		gaokun_ucsi_usb_notify_ind(uec, idx);
> -	}
> +	guard(mutex)(&uec->usb_lock);
> +	port = &uec->ports[num - 1];
> +	port->usb_fallback_deadline = jiffies + USB_EVENT_TIMEOUT;
> +	port->usb_fallback_pending = true;
> +	mod_delayed_work(system_freezable_wq, &port->usb_fallback, USB_EVENT_TIMEOUT);
>  }
> 
>  static int gaokun_ucsi_notify(struct notifier_block *nb,
> @@ -391,8 +404,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,
> 
>  	switch (action) {
>  	case EC_EVENT_USB:
> -		gaokun_ucsi_complete_usb_ack(uec);
> -		gaokun_ucsi_usb_notify_ind(uec, GAOKUN_UCSI_NO_PORT_UPDATE);
> +		gaokun_ucsi_usb_event(uec);
>  		return NOTIFY_OK;
> 
>  	case EC_EVENT_UCSI:
> @@ -402,7 +414,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,
> 
>  		ucsi_notify_common(uec->ucsi, cci);
>  		if (UCSI_CCI_CONNECTOR(cci))
> -			gaokun_ucsi_handle_no_usb_event(uec, UCSI_CCI_CONNECTOR(cci) - 1);
> +			gaokun_ucsi_queue_usb_fallback(uec, UCSI_CCI_CONNECTOR(cci));
> 
>  		return NOTIFY_OK;
> 
> @@ -437,7 +449,7 @@ static int gaokun_ucsi_ports_init(struct gaokun_ucsi *uec)
>  		ucsi_port->ccx = USBC_CCX_NONE;
>  		ucsi_port->idx = i;
>  		ucsi_port->ucsi = uec;
> -		init_completion(&ucsi_port->usb_ack);
> +		INIT_DELAYED_WORK(&ucsi_port->usb_fallback, gaokun_ucsi_usb_fallback);
>  		spin_lock_init(&ucsi_port->lock);
>  	}
> 
> @@ -523,6 +535,7 @@ static int gaokun_ucsi_probe(struct auxiliary_device *adev,
>  	uec->version = UCSI_VERSION_1_0;
>  	uec->nb.notifier_call = gaokun_ucsi_notify;
> 
> +	mutex_init(&uec->usb_lock);
>  	INIT_DELAYED_WORK(&uec->work, gaokun_ucsi_register_worker);
> 
>  	ret = gaokun_ucsi_ports_init(uec);
> @@ -548,10 +561,14 @@ static void gaokun_ucsi_remove(struct
> auxiliary_device *adev)
>  	int i;
> 
>  	disable_delayed_work_sync(&uec->work);
> -	if (uec->registered) {
> +	if (uec->registered)
>  		gaokun_ec_unregister_notify(uec->ec, &uec->nb);
> +
> +	for (i = 0; i < uec->num_ports; i++)
> +		disable_delayed_work_sync(&uec->ports[i].usb_fallback);
> +
> +	if (uec->registered)
>  		ucsi_unregister(uec->ucsi);
> -	}
> 
>  	for (i = 0; i < uec->num_ports; ++i)
>  		typec_mux_put(uec->ports[i].typec_mux);

-- 
heikki
