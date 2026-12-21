Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862751;
	b=V0HnaMGcXGgh/h2yVTgcIorxU59GB0aDbY3Mdev4AGHSeUvXNw79C3lJTsF5GsSgky20
	 g3c0YxzOEwgdWgQdU7IusNM9fImuKJVplCBz5YjixF3ZB2y1Bn+dJ9DFiyW/QPP7l5G4X
	 PbIK+jVy8q5KKlNadSTt1DEAvJUdbbqdJvaG6VBGfZCfNhrdRgP9M76oHSSDXa7f/lHpz
	 zbqcZ6oamPjeBHLPb4wNgnP3jCbyt0Dr97nKU7p7bmex1Qe1ZPpqSfs5K9kPAEZZkwUXN
	 OlK/rCVWTPfef6w4K0xYofzOGMF/LLCBSGft5I32e78IYe9YKdMjlPIMXbj88yGQlvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862751;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Lhqy1yeNmJ2nMsIDCXVBD3L12ggJSwLvlLyywUBhAhE=;
	b=UQZSdaCRrVb1t2OOk07CGpn8W9MXtG/Y1KUpX4Kte1rZ09MNtArxu7YYjFR0sg44lVb8
	 VCo/Q7v1d8I7PvYkrBaHyV2mOpTuCjRk+OCj0g7v3JSjIoyLIvtk/N7zVEtI6l7cKEoTK
	 Wx5XUIyCYJTx4qaZHuWNTtWDHyhlnifZ0nWML0C5J2QS6BK5I/IdtWUspUXCN/j7M8LIY
	 LvunF4JsenRvpOg1ypmlXX4uF/iUuVFfGdzN9gze25lm19lFwHB9EDI7av1xaD2TFOV9V
	 bLO5Sl4/XCXcqOyrZtnyp430bqxzFGObbai+5nuTS1oHV/8xrvL3ekmBBzkZXb6ahpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="i/E1Msmv";
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CFA606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 14:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44CFA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i/E1Msmv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797862751; x=1829398751;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Lhqy1yeNmJ2nMsIDCXVBD3L12ggJSwLvlLyywUBhAhE=;
  b=i/E1MsmvqQfYBL7wyMi+29wgOmEv4uxryKv3uq3q4UohIuVkBYv1C55E
   KD6+ztjXGWaem4tA+Vj3HeYcVrZ+WAtxA2OV4I9DNI7HMJW2DHSIopRpF
   dG2nrkJhqo8xQopSsk8eHXaFL2k+Yk15kJoAXqDOJ0ztDEjmUjfHp5FzY
   9666Q8kSvwFyM/RbV+Biy8dZ87Cx+xCy8QRZ5rLMCTIsEwY25HdbTrFUo
   eISiQZ0R8HqZSqaOcQwKfkLkCG0eg+Ls9Mt4uYowfmr4jpcVShhOYPC0J
   gLePhiMk46dT7O34PxWbjk4FntXyD/+mliaWRU4nj6r7BJzB+Qi6Q5WPG
   w==;
X-CSE-ConnectionGUID: osOHUWkqTwKJphvtYxYJ9g==
X-CSE-MsgGUID: DdmPthwOT2m3sqIHZSqA8A==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6833549"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6833549"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 06:19:07 -0800
X-CSE-ConnectionGUID: HIdxrW7HQ7+uEagsECjp2Q==
X-CSE-MsgGUID: xS1QDDP1TUC+ejwjKhlV8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18624071"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa008.jf.intel.com with ESMTP; 21 Dec 2026 06:19:05 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 7159099; Mon, 21 Dec 2026 15:19:04 +0100 (CET)
Date: Mon, 21 Dec 2026 15:19:04 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Andrey Derkach <gabin278@gmail.com>
Cc: Badhri Jagan Sridharan <badhri@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Kyle Tso <kyletso@google.com>, Guenter Roeck <linux@roeck-us.net>,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH] usb: typec: tcpm: Wait for SinkTxOk instead of polling
 for it
Message-ID: <ayk1WCZNgy1e0nHJ@black.igk.intel.com>
References: <20261219094902.2250467-1-gabin278@gmail.com>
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
In-Reply-To: <20261219094902.2250467-1-gabin278@gmail.com>

On Sat, Dec 19, 2026 at 11:49:02AM +0200, Andrey Derkach wrote:
> A Sink that finds Rp at SinkTxNG cannot start Discover Identity, and the
> discovery work is re-armed to try again 100 ms later. Nothing ends this
> if the Source keeps Rp at SinkTxNG for the whole contract. One USB-C hub
> that offers only 5 V does, and the port then logs "Sink TX No Go" and
> gives up again ten times a second until it is detached.
> 
> Remember instead that Discover Identity waits for SinkTxOk, and arm the
> discovery work when the CC change to SinkTxOk is reported in SNK_READY.
> Arming or cancelling the work clears the wait, so detach, hard reset and
> a return to SNK_READY work as before.
> 
> Fixes: c34e85fa69b9 ("usb: typec: tcpm: Send DISCOVER_IDENTITY from dedicated work")
> Signed-off-by: Andrey Derkach <gabin278@gmail.com>

Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

> ---
> Tested on a Xiaomi Mi 9 SE (SDM712, PM660 with the gen1 Type-C backend
> from David Heidelberg's RFC [1]), on 7.3.7 with b1c46affc996 ("usb:
> typec: tcpm: don't wait for the VDM discovery work") applied:
> 
> - a USB-C hub with a PD 3.0 charger behind it that keeps Rp at SinkTxNG
>   (5 V/3 A contract): without this patch Discover Identity is retried
>   every 100 ms ("Sink TX No Go") for as long as the hub is attached.
>   With it there are two attempts, one after the contract and one after
>   the hub's DR_Swap is answered, then the port stays quiet (watched for
>   80 s).
> - a USB-C hub with a PD 3.0 charger behind it that sets SinkTxOk
>   (9 V contract): Discover Identity, SVIDs and Modes complete as
>   before (DisplayPort SVID listed) and the port stays quiet afterwards.
> 
> [1] https://lore.kernel.org/all/20260926-typec-v1-0-31adc19f32c6@ixit.cz/
> 
>  drivers/usb/typec/tcpm/tcpm.c | 21 +++++++++++++++++++--
>  1 file changed, 19 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
> index d839695f6f34..588726b96524 100644
> --- a/drivers/usb/typec/tcpm/tcpm.c
> +++ b/drivers/usb/typec/tcpm/tcpm.c
> @@ -545,6 +545,8 @@ struct tcpm_port {
>  	struct hrtimer vdm_discovery_timer;
>  	struct kthread_work vdm_discovery_work;
>  	bool vdm_discovery_armed;
> +	/* Discover Identity waits for the Source to set Rp to SinkTxOk */
> +	bool vdm_discovery_wait_sink_tx_ok;
>  	bool state_machine_running;
>  	/* Set to true when VDM State Machine has following actions. */
>  	bool vdm_sm_running;
> @@ -1781,11 +1783,13 @@ static void mod_vdm_discovery_cancel_delayed_work(struct tcpm_port *port)
>  {
>  	hrtimer_cancel(&port->vdm_discovery_timer);
>  	port->vdm_discovery_armed = false;
> +	port->vdm_discovery_wait_sink_tx_ok = false;
>  }
>  
>  static void mod_vdm_discovery_delayed_work(struct tcpm_port *port, unsigned int delay_ms)
>  {
>  	port->vdm_discovery_armed = true;
> +	port->vdm_discovery_wait_sink_tx_ok = false;
>  
>  	if (delay_ms) {
>  		hrtimer_start(&port->vdm_discovery_timer, ms_to_ktime(delay_ms), HRTIMER_MODE_REL);
> @@ -3005,8 +3009,18 @@ static void vdm_run_state_machine(struct tcpm_port *port)
>  				res = tcpm_ams_start(port, DISCOVER_IDENTITY);
>  				if (res == -EAGAIN) {
>  					port->vdo_data[0] = 0;
> -					mod_vdm_discovery_delayed_work(port,
> -							SEND_DISCOVERY_VDM_RETRY_MS);
> +					/*
> +					 * A Source may keep Rp at SinkTxNG for
> +					 * as long as it likes: retry when it
> +					 * moves to SinkTxOk, not every 100 ms.
> +					 */
> +					if (port->pwr_role == TYPEC_SINK &&
> +					    port->negotiated_rev >= PD_REV30 &&
> +					    !tcpm_sink_tx_ok(port))
> +						port->vdm_discovery_wait_sink_tx_ok = true;
> +					else
> +						mod_vdm_discovery_delayed_work(port,
> +								SEND_DISCOVERY_VDM_RETRY_MS);
>  				}
>  				break;
>  			case CMD_DISCOVER_SVID:
> @@ -6742,6 +6756,9 @@ static void _tcpm_cc_change(struct tcpm_port *port, enum typec_cc_status cc1,
>  			tcpm_set_current_limit(port,
>  					       tcpm_get_current_limit(port),
>  					       5000);
> +		else if (port->vdm_discovery_wait_sink_tx_ok &&
> +			 tcpm_sink_tx_ok(port))
> +			mod_vdm_discovery_delayed_work(port, 0);
>  		break;
>  
>  	case AUDIO_ACC_ATTACHED:
> 
> base-commit: e6fe05cfad675ef3c025519e6e5981f7273c6afe
> -- 
> 2.53.0
> 

-- 
heikki
