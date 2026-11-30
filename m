Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039799;
	b=ZTtwzlGiTN4apSu5/eo1SJUmfMAcZHgGB4HR/vfFttOQ7nxfbbgX3AxbD33G9kojcOLA
	 WhMLMX/SuWCV3Sa4ldn5+7T5Z2yuRlhNhcIy1dPHM+GeumuMnQ6OeXGRh1ps4+wIWX66C
	 a/5dXuOt2VZjJUfhXzi33ZEw7WAFcHOmzvf0X3DkROg5xV++p3PSMa3X4EhUkSddlMvIE
	 SnhmNxPGX6Vn90TFAu+k2l10H4dLQG5D44JDJkJN7etsm7Loj0AZxaPqD01VjWyEW3v3z
	 obRp/sXdThNiOkn9wPd9Ss6E6ICpCJONjDhXBVw1q4PFnhICKqEWuaGJ95gEGh2VoBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039799;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QFD5C2UXEWcYj5NFBwsMYfSFyBtsTkfrHYnhuCo0e30=;
	b=c89djiT3lhAU2GPWUT10A195fvBacpqLQbqu/dhQLYaIQU43eIEEKOulgzu/Tk2JjB3m
	 YbdaHaQHPL/5co41WdGeQqOIYfANoJPelW2U1YbZKYl5H3/uVWVFA98aHmueVg2J7YB7j
	 QxytpVG6BkJ1KwM1Nky99KZ3F6kwbN0KEZ+B+hT81QJarGPxIVOAwVhoJ5JEH0A+YPh4s
	 9oSCfDo2cGeXA0Df6PhZicbtFTr8k/4HNvzix/ZHf7rCcmXM3TywhqNPxC+kS3qpy+uIt
	 qbX1o3XNNuxlh3q7w6KjYZH1Mn0qfcy4fbraeDT6Hv5eEQjuVoZGgmAdQgzRVMgtU1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B6keK8SU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840B9606A31C;
	Mon, 30 Nov 2026 11:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B6keK8SU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1323A1F00899;
	Mon, 30 Nov 2026 11:56:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796039798;
	bh=QFD5C2UXEWcYj5NFBwsMYfSFyBtsTkfrHYnhuCo0e30=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B6keK8SU7kjEv6JTqEaQ3paX1LO9uQMIj8ziTfoc9gjId1TECJzUi+M18lGjFz3OO
	 0zfgvd/K9AoWMvVtADdHESAUucr/OJlWxWWoY/dpwip0pwZacJsffEqz+hRuxIeFeh
	 +pbSQJcsb5mpsZQ9CA0L5XArZri8RpXw7VZa6nxI=
Date: Mon, 30 Nov 2026 12:56:36 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org
Subject: Re: [PATCH v2] usb: acpi: Get correct location data for Apple macs
Message-ID: <2026113021-handstand-angled-5794@gregkh>
References: <20261123062519.11531-1-atharvatiwarilinuxdev@gmail.com>
 <20261130095044.1504-1-atharvatiwarilinuxdev@gmail.com>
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
In-Reply-To: <20261130095044.1504-1-atharvatiwarilinuxdev@gmail.com>

On Mon, Nov 30, 2026 at 04:50:44AM -0500, Atharva Tiwari wrote:
> Hi,
> 
> Can I get an update on this, please?

There is no context here to provide any such thing :(

