Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999623;
	b=rhnTMACeRV8AxwuOJeZU/1NRibCfqmal66OcmLouBIWusLzcFovNkXX3zFhq42nJlSz/
	 vE1L+ImkfIbq9jog/fcSC8CumGOmIO7KXgFHDlWhcduJiIJqneCB1tppgSCkq8rlNpwGm
	 c3sYo0k4+aJZeNUIFbdqg6byMp6wYUnc2D+ww5eeqldkWDUxTGpa4X0dJtO+JZpJbEJH+
	 ueJ7sNruC+WodVbKklwfSgcC8PWdHvhS3vJl5q2QEd9tTMWKoCOT6DOk3vUnxzhVjx6K0
	 6CBfC5zvfvd0uOXyjV0LPaukxorJ+mzDVkeHqCbkMFPmZ+DZltjmQrPDq792Yv6f6JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999623;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ugYQ5BqDAPWBSf5LSa3J+SYx+On+FyJOrdWnCcjqJJA=;
	b=OX//mEk2hVgA/FmiXLZDt4xqcurkQSTOz4m3alpDNYeH+TYaU5zV89UO7/LjOlpqZGkE
	 Hrha5gEbAnuEFvR1DB2zS2k3V3eHXyttzBVgwJ8TC5Ws6Alube/u83Fvd0Omym4Z8BCLY
	 sq1Xe3aFCv7ET+9feotuT8VOWQCFCIMYyz/ktTZ/RxsKJQLQ4uuGWv4J4/geeViWBbr2V
	 jHhtFXC15pL43yQ0SWVceJ8kKc/iDIAOObXl2l8R+E42vLSSlHUp0vgbV3vm71EfNqfu3
	 tYGkUzIH02MpNVut52M0s6SBapuZk/mBc+5RSijNHYKix/26j8iW9V6j1eFHSdHAc3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uoKYEK6j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91E9606A31D;
	Fri, 11 Dec 2026 14:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uoKYEK6j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E450A1F01563;
	Fri, 11 Dec 2026 14:33:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796999623;
	bh=ugYQ5BqDAPWBSf5LSa3J+SYx+On+FyJOrdWnCcjqJJA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=uoKYEK6jbFZE3eZ7aEhbnaa1OFkvlvjYg1LkBdfMoiU3WNbfTM1CTTkeKHYgAMACJ
	 fbpsE7GZuAP/CQN+V8452EWHg7Z+kWzoReJmrPIuFWQNSLJnGh8xwQSpH8pA3uDlTC
	 7bZaUbp10kko8BrqzUXvh7q8jMtZgzr0rAW/E1I4=
Date: Fri, 11 Dec 2026 15:33:41 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: linux-usb@vger.kernel.org, "Rob Herring (Arm)" <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH v8 1/2] dt-bindings: usb: dwc3: Document Renesas R-Car
 Gen5 DWC3 xHCI USB controller
Message-ID: <2026121122-morse-prominent-2b86@gregkh>
References: <20261129171800.279922-1-marek.vasut+renesas@mailbox.org>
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
In-Reply-To: <20261129171800.279922-1-marek.vasut+renesas@mailbox.org>

On Sun, Nov 29, 2026 at 06:17:55PM +0100, Marek Vasut wrote:
> The Renesas R-Car Gen5 SoC contains multiple instances of DWC3 USB
> controller with glue logic wrapper around them. Document the glue
> logic and DWC3 controller.
> 
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> ---
> Cc: Conor Dooley <conor+dt@kernel.org>
> Cc: Geert Uytterhoeven <geert+renesas@glider.be>
> Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
> Cc: Rob Herring <robh@kernel.org>
> Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
> Cc: devicetree@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-renesas-soc@vger.kernel.org
> Cc: linux-usb@vger.kernel.org
> ---
> V2: Rework to use flat bindings for generic plat driver
> V3: - Support one or two PHYs to correctly describe the hardware
>     - Make maximum-speed optional
> V4: - Use ref: snps,dwc3-common.yaml and drop generic dr_mode/maximum-speed/phys/phy-names
>     - Switch to unevaluatedProperties: false
> V5: - Limit maximum PHY count to 2
> V6: No change
> V7: No change
> V8: Add RB from Rob

Does not apply to the usb-testing branch, please rebase and resend.

thanks,

greg k-h
