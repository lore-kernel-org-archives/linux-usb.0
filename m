Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797495877;
	b=eNZQTzg1FI9g/22x1h+/vjZkOdQYDV3RApo4v49zeM6jEvxQxH/1hsvLMA868NmJz82T
	 zg93uDtAA1HTOG5xdt5OH6sttZIQmccYlEyUQSRuVbFgbR8qw/wbvd0UTpGPeErmYSQ/8
	 7Ypk/Qblaf1Z1q+uw8o/JmrOQDC+X0IPh5GCM9N0HmQflAv1QeoiHHVxsyXV6EgK/36yg
	 CAxejBm+Le+geP/Ve9LznDcymCCHlEiUUu+dUK8ixqGK72uZzBTwKDE8qDChDo/Oyh9Uu
	 +pJGJ1+gxGZXd6OkmQhssK7A2N4EAeIF6wGVIVZPDqer2RP1QQydXS7xj2eDMkqwuJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
	b=jPFeuyPHrArRvdUo1y1YmP3O6Vh9gSk5rbLHWi+zk6CfY/rg5cwPqXimcWz35wckl/6m
	 QqsXg3lWrO6Syp+wDfT8vAMK8Doa4L1zMlOVBngX8lN+GwBjy8h58DJ8/wbqT62G74wF2
	 sxhh8COS9r6JZ8rwitNQy9hnnmyajVVEQUZes2oWUMDhT/AoM1cQ/eE4ubKdQ4x33UkY2
	 Qn1ROgwzaZjrm+1DNe3q6TexoRcHOXSSYmW/42ZDGst7w6SA6DOmeJNuGS0nmopVvCuTM
	 UAyDqhOCEg8vY4WscNSV+Ada5sZOCAv0tv1CIY2oQPfpY3L7td0A6oZg8wCgiwu+0VA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xANvnS+b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FACD606A32E
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 08:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FACD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xANvnS+b
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b02b618e6cso543851fa.2
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 00:24:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797495874; cv=none;
        d=google.com; s=arc-20260327;
        b=VJV3qVRvmja+VKCyKxM2pdzo5hCjHFJeIhHF5t7qP92YnIYESpU+PiPsg/jEmjMa1j
         pAYIvopiNijRRGa4Ed7HhYBeFvwED1PwXvoAJTygwXaPW2hGA70p+BB2hKuiFONzTqN4
         lIOTcwTSQpaMOGPE0OtL254LJEY1ZB3ZSbjGXCs3k2O3OQWY49JecSgwygMVKVDkG/jM
         jgdJ8YmIw2fYvvnmM9nu4Nt5HZWHIi8om4fHmSpSeTRjc7JCyK6fl9JB4vq5wm14B/sR
         utIckO2m8kelpQgYzWiVWjqoZ2idLh5MMhNaiGObjUyf7bRXk5wzjOp1cvi28pj29oqm
         VutQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
        fh=LJ0QTFRCz2KbatOuPVEfTtClpcsB1LSC4Zqr2eLugAg=;
        b=GD2sN5+mnfwsvUgtNWTdi5zcHCAo7jJh3rHLq7N0SHJVJjExK8lQvya8w/tozirkxB
         C9IPubQZxldjvMvIAL18NOhvaBqMYtt5DRGvvFNOLzyWXQfovcWR8wPPx5xYCUIgD65A
         qKF7dj1wKVr6NYX3ZcWNJNs7zfaG89G/bxF2JbqQlfoPUUszS/wbI/mtFOiIccCxZOH9
         xh2jpRbM5YcJDWF17O4SFKaNFrs7IR4PcqswE5ykxrSbAGhbTtXViAFIPIe38BlmSn0k
         dpBOyM1Zv0YLSYlvu2lfn9Owu1p9WT9dnA1KVLwow/IBdce7hgE7ZIRtdcuR2pGvVaCE
         bA+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495874; x=1798100674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
        b=xANvnS+b95jqf+lz0PrriQPA7aYnomEAKcyCpKN26y7pTOWAuLAh6UYujiWmQq7wld
         waRJEF9O9Y9UgiEpAToQeS/UpcnV3sOye1RqpUBtq5UDTbdB5Ph3JunrtQHBkIavV11c
         rYPoawH3fbaTPDBnwK3TBUktZc214GrX4RumNknUh+nz/1uCXsUTyT9ShAfX0Mn5kUKo
         TyYmCnJ6do81pGebWvsjmv9bNZX/QaG1668oDbJTEG2jfA156be0i072BVaQCEerIyf5
         7Yzs8wE11se64HOqpyqRKhPbrmqikSL+KeVdaZmFJ105w3Cqbte5v3f/vh6mc8oS9x00
         FWwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495874; x=1798100674;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
        b=mVKDV6xoYxEw5CnKRjJkZ75tABIFZN9+qGB3vXwyUJosLz6Ofqixt4IJLw+i8YtGPN
         b1F8og3RITr4R3LPk58EpLD3f4JeWZtLpOt47d+eYoqyp/4QzrUG1VFDpFpBNqAnGyXC
         Q8U/00pEoNRmIgXmB6rVT383IWB6fmP0vSlREk9yVTFcJGQ3w20v77gG/fcM59zlGcv3
         M3vbyKASLgeWsJ2I/E3GvDIuWqfKLmFgPblhx6LpveuTKe+ePvx2hg2CJ61PKZ7iSSzP
         7AMS7dZQhDgl8G5XJ31xHChDxZVQJPeNwoNZ2vs+RPdkYHyn8VPaG/TEiAekSY3+yOP/
         nlng==
X-Forwarded-Encrypted: i=1; AL+hErGwC6oeYS7DwHLEc5iw6gXuESbOg9t2R8sYsNaK5uEitQejYiufWLCLlcmVGbfoKfY851FZKbnvpgg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzaxZVwUUf/7xBOiJ9Swx6CkwlYR/z02CL1F2nw1vytR+RR20V
	QcX/w/VjywRyjMfJMhHgMM7K7yXvk/eAmprAVZ89Tmp3j6ekt/Bgpbj7L8u2pVWmj6U7q5Oa9x2
	VIXYPhlJ4gm/obAG55C75R4PvlI/L42o=
X-Gm-Gg: AZFdTZfECjrjilsmbgNDMKSm8WNVVcC+fwHy28Q8swcUTkitlFZ11ToqCBnnmX98T7B
	857jcz6dNJI8aaTaWZwdFNswaFFy7tYonlWh3WGSht1Lt3jtvfUk3TyomaqqKxUEam6qissG9XM
	V2RXztomwEPBaxPVjhaHeUWNdMDBk2lbCgyQqbUGA0y8vD368eJ0HYlz9BAsOGfToBBQU1/XCmC
	U6qqnJu7ViwR59cVcP6mCutzb5Zl6kwHfh2tSxdh4RyLShbT0x6SGwCC5NZn6yK14+5wT7rRXxJ
	jFXr0eDfSYfH1qoqNqAc0OEyWPh1k7bvGbaehOf6ESn/JcMoVfOvy6Jg6KZ25dPAySzIEmqnf7F
	cSuUbd2rJImOvb+6cwkD/Qj/K8s6J4Bvf/xOlrgNYPkqIqspvRXZasrMRorbnmPZ2eG39JH6raK
	EjVwnrMI4YPzff5vw64gb1T+wnkgi4OwhhhXCDUB9JBob2v53ugE2/aEarZNzdV6fYxDsj72CNO
	9yr6bOOHSmauY4BgypuhIOqpWpDZF8Dm7ukRRUSrRRp4crwzHG0uMaTikTXBXe+tjFAcjyd+g3a
	5d3LEUywoHs/27ShfaY=
X-Received: by 2002:a2e:bf07:0:b0:3b0:3bf2:dc4d with SMTP id
 38308e7fff4ca-3bb9ec6a0cemr1877281fa.0.1797495874336; Thu, 17 Dec 2026
 00:24:34 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216200806.1110049-1-gary@garyguo.net>
In-Reply-To: <20261216200806.1110049-1-gary@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 17 Dec 2026 09:24:22 +0100
X-Gm-Features: Aa3M54q7NKPcFDjLU3dKJywA0HhKMmROkPYQ1YvFltAI9IFi3W-fjCBGIIEenMA
Message-ID: <CANiq72kG8q6oqsS7ddx09OOAS7NRJ82a=8_g_J2jmiPXrQ_8OA@mail.gmail.com>
Subject: Re: [PATCH] rust: doc: fix incorrect rustdoc indentation
To: Gary Guo <gary@garyguo.net>
Cc: Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Bjorn Helgaas <bhelgaas@google.com>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, 
	Markus Probst <markus.probst@posteo.de>, rust-for-linux@vger.kernel.org, 
	linux-pci@vger.kernel.org, driver-core@lists.linux.dev, 
	linux-pwm@vger.kernel.org, linux-serial@vger.kernel.org, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:08=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> Rustdoc strips shared common indentation from code blocks. These code
> blocks have a "///```" instead of "/// ```", causing the common indentati=
on
> to be zero and thus the leading space of code block is not stripped. As a
> result, the rendered docs have a spurious leading space. Fix it by adding
> the missing space.
>
> Signed-off-by: Gary Guo <gary@garyguo.net>

By the way, I requested a Clippy lint for this a while ago, so:

  Link: https://github.com/rust-lang/rust-clippy/issues/15023

Cheers,
Miguel
