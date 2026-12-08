Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765898;
	b=fYHiFdczq0xvzb5RU3LPH1RhXghiXFk+m9XE3Fn3fh+reljj+bOL05j8rYwavG2/CNgs
	 2YkcV4DJZinWqaT1QIn82DAf+5IhUCNIcXgpHspkGBfJ3mXV4qvZQTSidZqDatrWGNR/E
	 pY15B2598EJdiRaATqWqLL7rZfI1v/sxDMhYSC9SMMUDKhOcDRx+NW3lmNkl9wYExvpkQ
	 Lp75+8FsB4rbJuhll4ZRmF72DZ+EZbJu9WFQf+UVSNTwAlyWbrrAt5QO8zsrbpW/ONC/o
	 xjfeDo8+O1BlcyjnG4lmzfvFZ3l1vlUkvGttSggQD+H4r4l+eZIY7GI2M4DHM7OMk4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nP73r8b+W4Q0+BgwjlO0AkLmlZLpA3D0xfTkcGSGn2Q=;
	b=ulj/MuZKsbPQD5SK6htZZs7rnp2Qeg1uhF/gvGccSpyM7X0VsBiieoHYix5dYK7oJlDK
	 WTERSy1KGpwLf9/Y9TfUdTqeB0StEMHzMQ1cu+i2FeUN4YiUV2OdzolIYZGpa71/GQVFQ
	 m1YtnNXvH8fVBlfl7HQh9tI0MOLgKud6qYZJ/enuxO+pRpPLu0NoGvZLaYidsHpmTM27V
	 gRGtRtD0Bna3b/61Kxws4AHWZYaMLmf4aTnH6HXwV6f5EcmBKsZnBeCZk/6EVQ+6ARdZG
	 GG7wkVaun8xdPeCjPerdlds6O7fZYhKQeUvgTUhYv0ccBGSz6jRkEXBps3dJsphraWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=Fsf4P8Hp;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B0E606A689
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 21:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2B0E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=Fsf4P8Hp
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-862aca1ed4dso122531a34.0
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 13:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796765895; x=1797370695; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nP73r8b+W4Q0+BgwjlO0AkLmlZLpA3D0xfTkcGSGn2Q=;
        b=Fsf4P8Hpwo69/BuqGMzecBPFqM/yXIyC8sdwQhmHzr6CwoqKVTHFYxbZavA/mAXyFI
         TTqfdgW615+KXnWRCGV+UXfnqY4Npso8Hqe8etqoafQwLdGrBj9n2dyYiFtetW7RYT2D
         gP5XcDRrvL8n7OkR3WdGqZDVFfmIAviOmbRgE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765895; x=1797370695;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nP73r8b+W4Q0+BgwjlO0AkLmlZLpA3D0xfTkcGSGn2Q=;
        b=A7cQGwcDdzg+8G3s1a+y+RLhpx/tYgixXj6q3p4OIYP5o1ifqsxcy6lqSnVeu95YsS
         KBKp9O6+OP6GvxjkqRGRG1VQE/Ik6ka1F8UQa9leSeKWCQ11ppfCYN5UGyCXargsNgyP
         4bSEtBk7n1SAjaSoniMEC5049ys7DejZtSDewiYYxfTxF8RRBF2jepaKXXo1rVYXro7B
         4oPUeDhb4cMLAt2IjeEuTvXoeznciMrQMHSNVVyih4+PzdEhBV87EMQBlhY4LLvd/T/a
         +xYlg5cYVk2hwSCEpc2wm/HSdO4vWinxsIRAGjsBjc+9I5wNN+t1Mtd4OSLOw8C1Uo0J
         /Ung==
X-Forwarded-Encrypted: i=1; AL+hErEzfxY0vYqOkbQkH7+Pr4n0B0gYTi0wv7rjOuExJYfyIi+MwVm8ZX+/dIVe2ZMGItyan1k2LRX6Bfc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9kuZfQWliVHIPrcLruTJy2rijWDii7tCGY2dS8huz+Wpu5GQH
	4FG1iYVVUxj9O5EQTkEB0n2DyVrS3HSvHZIko83G4stc+d47hrleSYPkdV3DQVcKJsk=
X-Gm-Gg: AZFdTZdrvcF4DMeh0us32cgTW44nsqpFjgfNTuIiz6LrukkqecWCdaff7kXTx4u/+7x
	3IjhgxUZLYc6mAbvImGnkd9g5STWhWcHM7zsI0pwCc5kgZcQMO26EOwyU/dRrAD2Zs+XIQyG5ml
	efotjf8P47rKmU72v7U44kWGBBsCEo+8jfWTqaM8ibi8z00acgHcrwNG7yigwQqxvItLn6S3De5
	WSo6TICEhMU4UzRsTfEKblVupe4MJKRv0nAhsGaSEc/fG8tmJuQ4Y8SxDh4MNeSNM7OLTS12MPd
	2dMWSSjD4aPhfLKcyyICUVkulbA76vR+ZsqnkaDLDLRkjhrKyhPBdbQ0oLmWrK3cNpEmc6f7zzJ
	lQeIA/Ugx+uMM1w8zawwg8z/ZU0c+qtixqYvgIc1gCbhnJbQ242TzLTBN1+yjoU3791mT0molRN
	pyyhZk5AB5WBy7DvUjibGPsZy8+az+8Ifianm+IjPgh1FXf2sra/kIHSqyNHIuMO4mh0FR6WkUc
	G/3yHFyJvZHTLi2DtwZpimLwJ7T9uusTY9ZSbpak7WVl1dXfJAfGCvUqjtF/wFOQ/c2v0D12JQx
	jnmQ8CwkIe3CZZEb7cJFuENwZkDn9DZXfrqpmfKR8UorQkUZpD0i4i0uaw==
X-Received: by 2002:a05:6808:10d3:b0:573:6ee8:23b0 with SMTP id 5614622812f47-57f93d9dcf2mr671128b6e.34.1796765895629;
        Tue, 08 Dec 2026 13:38:15 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9609a09bsm248167b6e.14.2026.12.08.13.38.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 13:38:14 -0800 (PST)
Message-ID: <563da14e-6409-4d8c-8b54-4eacbe762b65@linuxfoundation.org>
Date: Tue, 8 Dec 2026 14:38:11 -0700
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] usbip: Stop tracking work context in event_handler()
To: John Ernberg <j@j-ernberg.se>,
 Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan
 <shuah@kernel.org>, Hongren Zheng <i@zenithal.me>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Nobuo Iwata <nobuo.iwata@fujixerox.co.jp>, linux-usb@vger.kernel.org,
 John Ernberg <john.ernberg@actia.se>, stable@vger.kernel.org,
 Wiliam Puranen <wiliam.puranen@actia.se>,
 Michael Grzeschik <grzeschik@puzzle.ch>,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261208212209.3537871-1-j@j-ernberg.se>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261208212209.3537871-1-j@j-ernberg.se>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 14:22, John Ernberg wrote:
> From: John Ernberg <john.ernberg@actia.se>
> 
> From: Wiliam Puranen <wiliam.puranen@actia.se>
> 
> The work queue used by usbip is not pinned to a specific context.
> 
> When usbip_in_eh() evaluates if the call comes from the event handler
> it doesn't actually check if the call comes from the event handler but
> if the call comes from the same context as the event handler was first
> called from.
> 
> This can result in "sticky" devices on the client side, due to the
> teardown path in stub_disconnect() being lied to, and thus skipping
> the teardown when it shouldn't, or vice versa.
> 
> Fixes: bb7871ad99ea ("usbip: event handler as one thread")
> Cc: stable@vger.kernel.org # v4.6+
> Signed-off-by: Wiliam Puranen <wiliam.puranen@actia.se>
> Signed-off-by: John Ernberg <john.ernberg@actia.se>
> Signed-off-by: John Ernberg <j@j-ernberg.se>
> Reviewed-by: Michael Grzeschik <grzeschik@puzzle.ch>
> 
> ---
> 
> Fixes an issue we've seen in our CI where USB devices remain in the client
> after the server side has been suspended, even after the USB device having
> been removed from the server.
> 
> AI was used to help us track down the issue and fix drafting. All testing,
> verification, and final patch was done by humans.

Did you test for regressions if any in a normal use-cases or was the testing
specific to the issue when the server side was suspended?

thanks,
-- Shuah
