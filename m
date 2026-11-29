Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795967344;
	b=5W2oLx6kuK2e471Q/2M9mmV27UUOYkWxhUkCZI9pXloSOYQm1nzTaCqe3t3WKzePg3EP
	 DQhQIU5TSeWropfWd1Ke5hE4z1i+6//hh0TutTqx4VVWMxukgNX+aHUXDdMwK7iqbJK7V
	 2vUXyohmGqBstXEFhUjfffXJS1ik4/a+BqG5b9fSUSKaPLAUF8FJHCAggFasXgrHeAELp
	 xYffvhQ1O43h6WqZaQfoBDmORwMSydoe4nhh1HpJLjXPwM+0JFRuE49TAh2mK1kc952SA
	 9Wi0c5Qa3QTIXzEpmS9amX9gcWPktaA+5Dh2BdrLGokU1T+kD5lZ97bpQOyiwlvtVcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795967344;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=uPed5hIulrepuZzJu1COwE7f9jRJd7rJTkASXzMCjJ4=;
	b=XPiUXJ3SuiEuqFZLUmyKEehi311EpJWXvJa/AutJBjXw4KE6BmraAHFzb0sX2wkDluzi
	 FIguyWceq1jgfdLhqRksqVRKIoOBvezuftojoA6flprsQmUyxM6c715cI7DSUawJjYDl8
	 DR5GPlspEvVGU9sYLFEvZ19dOk80m4LlhTmfyyceewhP0xyDsJpHTg6d6tWSh/rbIXu+y
	 FKbWYO7yPTvAKQFLSLahSfdwvqaeDxdBDKQK468lmkjWo0W161jJp9VkwCm+u9Q8uX4vA
	 9QC19xo3/W+UFmJ/BXdEm4aAnZU0jrxnF1q2L6gsVa414MLKu872zkUeV+Bn4ek6SGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=IOjOpEEg;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B55606A31C;
	Sun, 29 Nov 2026 15:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46B55606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=IOjOpEEg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=uPed5hIulrepuZzJu1COwE7f9jRJd7rJTkASXzMCjJ4=; b=IOjOpEEgYT8/SlgSN2oOBDfFAH
	cmh4fp4jAHwggMxPv6pOtL+DJvCQbEshxnfTY0iKna8Ursg6ja3cjEkohek0r+1yxNlC7LZn8fPQl
	CB6hHY3cwSjU1WiQ/V+NBwPf/9TPaWYWgVW+jUtKSrpZtH7r26oE5wHE+17clTg+1nGQ=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xXh93-002AI7-AX; Sun, 29 Nov 2026 16:48:53 +0100
Date: Sun, 29 Nov 2026 16:48:53 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Birger Koblitz <mail@birger-koblitz.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 3/3] net: usb: ax88179: Enable PTP
Message-ID: <b0be6f63-f8c1-4d6f-99a1-bf709e70dfd1@lunn.ch>
References: <20261129-ptp-v1-0-8148c402beaf@birger-koblitz.de>
 <20261129-ptp-v1-3-8148c402beaf@birger-koblitz.de>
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
In-Reply-To: <20261129-ptp-v1-3-8148c402beaf@birger-koblitz.de>

On Sun, Nov 29, 2026 at 10:29:52AM +0100, Birger Koblitz wrote:
> Adds a module parameter ptp_enable which allows to enable PTP
> support in the module. The default is not to enable PTP as PTP
> is not compatible with segmentation offload on the AX88179A.
> 
> Add PTP configuration when the module binds and when the link
> comes up. Add ax88179a_get_ts_info() to show PTP support
> in ethtool.
> 
> Add hooks into the TX and RX path to handle timestamps.
> 
> Signed-off-by: Birger Koblitz <mail@birger-koblitz.de>
> ---
>  drivers/net/usb/ax88179a_devices.c | 149 +++++++++++++++++++++++++++++++++++--
>  1 file changed, 141 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/net/usb/ax88179a_devices.c b/drivers/net/usb/ax88179a_devices.c
> index 69095110e70435806a99274c50d79e86016ec9a0..994e749ffaa2b5e2d7c1e1ec362bd55b9c882a86 100644
> --- a/drivers/net/usb/ax88179a_devices.c
> +++ b/drivers/net/usb/ax88179a_devices.c
> @@ -4,16 +4,21 @@
>  #include <linux/phylink.h>
>  #include <linux/if_vlan.h>
>  #include "ax88179_lib.h"
> +#include "ax88179a_ptp.h"
>  
>  static int ax88179a_reset(struct usbnet *dev);
>  
>  #define AX88279_EEPROM_LEN			0x4000
>  #define AX88179A_EEPROM_LEN			(32 * 20)
>  
> +static bool ptp_enable;
> +module_param(ptp_enable, bool, 0);
> +MODULE_PARM_DESC(ptp_enable, "Enable PTP hardware timestamping");
> +

Module parameters are not liked. Is this needed? Why not always enable
it?

> @@ -182,6 +190,7 @@ static int ax88179a_suspend(struct usb_interface *intf, pm_message_t message)
>  	}
>  
>  	ax88179_set_pm_mode(dev, false);
> +
>  	return 0;

Stray white space change.

>  }
>  

	Andrew
