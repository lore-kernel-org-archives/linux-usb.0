Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517806;
	b=3BpDk3dLOScrcLTVHMt03u08PnGK5rGFR1hF5sq8CfxAgZeQNELyFsHh9hc0wazkvDin
	 PbdQwAebBalnpNRAiUhc31Yc3HHNAhfAQ1uAlK2AN74LJ/UtcSdvUHUesygVy47j269fv
	 76nt7Ogrqfie3vaAPzvdd0DOIc75crwhOjXiMV/RMD8DxHC1D6SS/o6e5VFFkH27dxIIf
	 fxfJwM4yibPqrkWcw7S20Adzd8jT+bRhMd7OQ7x1mvEN+bDemdMOsgeOSmT/qGM6gj1vF
	 nXKB5J6g3CUIIU1kuVKmsLMgIH5C9Rc68RgyeB3Xw3c3vT6Fur/ykp3TeFweLIGlFIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517806;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gUS2YtaMgjZb8g3s2rEEB+we0ak4OlAexmVnt4FAnWM=;
	b=Wjw4+8n/Z2P3ijwR3MXvdW/2NiwfRzAEsYfnrxrjlphDeuphv3CP9u0LSzA37gyoMdMC
	 AbbULiKtYHyNgnsYH66KNA346Gicr69u2tCdExfB2XzAcMyQq3+7saSr9oecdiIZI2y4U
	 TWvoiCWZfTtJNEZ/th+JvsZVTKHAIPBsVzKywdnq7sp1L/OyS93pFzvjVFomKHNRvWjv3
	 oXfyDufoUBQzWRVjQ2J58tQARtI4imMMCv2Z49dI3uDMqcWw2yjU937T2U1a1ve4D+HhL
	 cnRaN3vRQdSNgZAYFoOLm6FghDZBwvOJX4aL7zHodABYxmXi7K3+j2na/VADKCXwtUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=InRmCj0j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED3A606A331;
	Thu, 17 Dec 2026 14:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=InRmCj0j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73B7B1F01564;
	Thu, 17 Dec 2026 14:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797517806;
	bh=gUS2YtaMgjZb8g3s2rEEB+we0ak4OlAexmVnt4FAnWM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=InRmCj0ju9AyoZe3S/LTpJ4pCJTWncWauEW7F8px7tEwSf2Z+P1VAzoAsHddWTJ0o
	 3TuG6G8500wpfNvYMXFyKdowi07KrDHzjV+C19AG79/fOmKeVrCMz7MAlJsK4n46sh
	 514JYEdfJNRm4PmMzq8173XHKw6PHuqPsqG7pyp0=
Date: Thu, 17 Dec 2026 15:10:24 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Johan Hovold <johan@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [GIT PULL] USB serial device ids for 7.5-rc1
Message-ID: <2026121716-riverside-catapult-ed03@gregkh>
References: <ayPD9qZ6ZaCmU2Hk@hovoldconsulting.com>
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
In-Reply-To: <ayPD9qZ6ZaCmU2Hk@hovoldconsulting.com>

On Thu, Dec 17, 2026 at 12:13:58PM +0100, Johan Hovold wrote:
> The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:
> 
>   Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/johan/usb-serial.git tags/usb-serial-7.5-rc1-2

Pulled and pushed out, thanks.

greg k-h
