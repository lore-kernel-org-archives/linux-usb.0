Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363459;
	b=q5ScoAHN9UwQJXl+Gkm2D/tJZaGfmTTmhhZgreghGaslHuRN1E+63wrY4reqATRTvFRZ
	 4H6psjpdpSv8YAGNpLaIGMnIsdnd/HUrmEHmLAbLszZKhWk6RNIQFfw6lbaXnzhxCk6Rj
	 3c3pPwBMEGEiAl2pOk2Xi/zKE4qromLuJkALb4XkWIqBSMkAE35/qnHPZEr/rL9uFa9XL
	 AJG9yxkO6Ln0i5jNEjyGH6lmSkupqd7oDNHvXpy2KlTnf6lAj5hjnuYKs4d6Ea8pJnoky
	 qEMK9EeOuIaP4bScMwU7sMaUAOrkJAFsApIGDkQQZXlvmbyAlKcdCn6T1J4LzN0/Bkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sfdtX+AMk0GV0DFugLCQwp2uj2b2EuXXPOZwDXZXvyA=;
	b=1aNgVM0/QFUj5SzdSvCgMhIEY/f5C1zA7wqQ6z3aVpQKpfzmSutlMXHYxJtYr3IU9aib
	 NqaqOgBZBMUnkLjbctW6kzptEMofbUyheY2lwWDMV6iVT15KU1i8cmGXRGP+mxTvXWvc/
	 8943lg8AELvZqWBWse/mc0/5E4M6tn1B0OQ7+jXfeuuB7229QdYeVsnb0IWkI3XSUU8fF
	 3AoqB2njtzjbSE/AI0idk+hV0RVZWA8DlU9hozT3SOuhGKdkN9U32cvUlKDGYejOamBAw
	 VhQsOoy/L6244Q1AvHeLrTGH0VD1CwFqvg2IWI10Fg6IGMtEgev+JCK4S/oZ/ejwAQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=axCIDxql;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E0A606A68E
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 05:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97E0A606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=axCIDxql
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso210741f8f.2
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 21:50:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363457; x=1796968257; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sfdtX+AMk0GV0DFugLCQwp2uj2b2EuXXPOZwDXZXvyA=;
        b=axCIDxqlwSRz8j7m7Xo4UmcKgi2/mKMNQpaG5yHvKWATtkL3tauFi2bdcoymioEZW0
         r02KTQikJuNyHygAxiM3rItPn+W57B++DODCoWYwvd0WGqTxmCzdQ9KLe6ygadJpsqhH
         fr9nSsgTlbRDpUstGGEtq1uJh4jKWYVfL2cr6KLOYE2axDZOyvQveGNWED4uMKD2aOLA
         vTCLBTdHw5zMdy+LOQzZS0T6jFoJ2Ri6ScIykG1baxFP75YP+klJJi33H+zPiFI/RKbg
         L2ubr/pXGdPPpHgPFpu468yDAgnXX9wAPqwW3EXvD+YqYOjXE+R6lXPiKxmr/eemIWsq
         IZKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363457; x=1796968257;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sfdtX+AMk0GV0DFugLCQwp2uj2b2EuXXPOZwDXZXvyA=;
        b=PgjSLRoq5DpsHvbDFVzTtJC7YNKi1uLsfpZ1kEbBF/9ka+VhCXpkfyHGGkCq0X3vZx
         j7F3B6SN7d5Fybu73AL6nCcsN4NVGN2ZabzhZwbNAQSa8sbDecHNCFAaAYkd7OUN+C4/
         RY8vco9m2vossbUP/x1sAIC/C584dTifpYbzt7grsOYm3zQ1bYlGdZay2KusrH9YGIDC
         Fo9SpzdJyjfaAThEumARr34IKHUBJtcFIsOJ7YjZ/N7EeI8Xkdv7Pz/LOJwfKCf2dXtm
         ikN6xGHjtILQLXSM35KL42PzdiJpOQJ2Y/oUCVoQE2qv+7f/gys8T+CV4OsmTYjyJgv9
         yJtA==
X-Gm-Message-State: APuU4Z9tT0Y1C95/5T0atnbTMPu0HfP0dpAc7HW+A8c9pdfKT3I8UTrb
	2CAQDTOz8z8EbF86hQU1iL7tcdEtbW1k7HKXUwkA0aYg4YH9HKyoQIFc
X-Gm-Gg: AZFdTZevyim6wc2wNFsIu7x+OCm13eB/cvnRqNxikzfSlvBheFATt8DdbLcUFPNJS4t
	3wAbASvixHl0tDdgbZhLBdRcFP4t1P1vQzGt+P6F9Zp2KCrxM6ILPPmfI7Al/snZc27A4utiLlO
	qGMaHK7TAl37Tfq/PFREb5dEYuQorYMkM7tBvv9fzplp8sxGhHmpp/+QtodsvIc0VF4NGYf/TOD
	9V+dqsV6K/i4nKoBDmF1EfoRJiljcWEnGUR9uoggDsOtVvXtLhdbYh8Iq7S2w6VDvW6L7IBweep
	oF4SFtCt0K6H8Ps9XGT/DCAOpDT/5dgc40vzF1YQg41iilDt6k+9iXh2jr6XXcAFZOnTWCgXSQs
	v1cL/TAl5HkLLcA7E9IKxaHutOM5iX6cNvx8ATv69Zyo3JYvhWVzWbVQqqA0VWLwiKgKbXmOPmf
	MztjYzq8ECoULKpMoz9aUXg4dXcw+hUBBDRwWeCRtbZJ7HQtsLgNgnauTHsDEQ8aNhUUkaUvnmQ
	MzoEq4NUvxDt/oJDmpyfgJWeoJek0Lwv+LxoAeDfl8w8jd3LSEGkfc/QASm3YR6d/VEahHl63Ei
	emangu9iLcUyy8t4ljA5a6mDe/wjHzeOd/B45ROvqE7MHfO3q3cESMk/BNQVa5iIILo7oXFhHv2
	ZrQxIINLaT4cF6L/oGqOpUw==
X-Received: by 2002:a05:6000:4a08:b0:48e:bf0:30f with SMTP id ffacd0b85a97d-4d1ea1d6039mr1706371f8f.34.1796363456990;
        Thu, 03 Dec 2026 21:50:56 -0800 (PST)
Received: from Raghu007.. (sgyl-44-b2-v4wan-174108-cust110.vm6.cable.virginm.net. [80.1.81.111])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm3392911f8f.37.2026.12.03.21.50.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:50:56 -0800 (PST)
From: Palla Raghunath <raghunathpalla.0209@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Neill Kapron <nkapron@google.com>,
	=?UTF-8?q?Micha=C5=82=20Nazarewicz?= <mina86@mina86.com>,
	Shuangpeng Bai <shuangpeng.kernel@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Brigham Campbell <me@brighamcampbell.com>,
	linux-kernel-mentees@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+6227549bd2c8a1ec8ba0@syzkaller.appspotmail.com,
	raghunathpalla.0209@gmail.com
Subject: Re: [PATCH v2] usb: gadget: f_fs: fix use-after-free of ffs_dev in ffs_free_inst()
Date: Fri,  4 Dec 2026 05:50:55 +0000
Message-Id: <20261204055055.42724-1-raghunathpalla.0209@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2026120350-conjuror-width-14d5@gregkh>
References: <20261120230711.14330-1-raghunathpalla.0209@gmail.com> <2026120350-conjuror-width-14d5@gregkh>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 11:16:58PM +0100, Greg Kroah-Hartman wrote:
> Isn't this fixed cleaner by:
> 	https://lore.kernel.org/r/20261120210616.2293426-1-shuangpeng.kernel@gmail.com
>
> If not, please resend and explain why that commit does not fix this
> issue.

I don't think it does. They are two different bugs on two different
objects.

Shuangpeng's patch is about struct ffs_data. ffs_func_unbind() drops
its reference with functionfs_unbind() and then still takes
ffs->eps_lock, so the patch moves functionfs_unbind() to the end. It
only changes ffs_func_unbind().

This one is about struct ffs_dev. In the syzbot report the freed object
was allocated in ffs_alloc_inst() and freed from ffs_free_inst():

  Freed by task 17408:
   _ffs_free_dev drivers/usb/gadget/function/f_fs.c:4336 [inline]
   ffs_free_inst+0x233/0x2c0 drivers/usb/gadget/function/f_fs.c:4152

ffs_free_inst() drops ffs_dev_lock between ffs_release_dev() and
_ffs_free_dev(), and the dev is still on ffs_devices in that window. A
mount with the same name can pick it up through ffs_acquire_dev(), and
the umount later writes to the freed dev in ffs_closed().

No gadget bind or unbind is involved. ffs_func_unbind() isn't in the
syzbot report, and my reproducer only races configfs mkdir/rmdir of
the function against mount/umount of functionfs, without ever binding
a UDC. Shuangpeng's patch doesn't touch ffs_free_inst(), so that window
is still there with it applied.

I'll resend v2 with this explanation below the --- line.

thanks,
Raghunath
