Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.201
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796954062;
	b=Wr+diXH4EJpfHrk7S2AJMu/sS1QLRChmnei3cRgSP5r3ZmZ8R1awYC1mWxaIM6qUNPBO
	 +JoP7+hak7dG5i/fglGGNkWaZmcOnWwvreiDcH0qs9q1XaGUgRu/eQupGLIWtFoTF7az3
	 PWlPIJRxyG5eQp1/Tp3YVL2DS0qtKOhwPZraIK+tyr0LsDNAysSq/cN9k9jY922haV8/t
	 I8wDI62doDqzVAbeTjQVMbY8ehyvcCQ9MLFOxEZoMKYwoeaSb1U8TXU4uFTwkKa79O6lO
	 t4Sa2p65eWdIeo44WB+A153SsS5uqLqLOm1mQCWRRknM48quRjzDzSyDytMss3H0oqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=g4XaHCMkMPmn3tex6Dg9T8oURL0R52FCL9SaThfjia8=;
	b=mRWWxN+TRgR2ykpUDyGJw5gyy7BN4VDaoR2vrdZShBnw5gYJSRQYcHCWhdSuyl42POXf
	 S6wwGcK0VeZaj1jIiXQORtiQLDLlIyniGlhX7QFTK8p+QMadFH8jnbupV51+i9g2l7eWj
	 CHsbaEI2UXaW4c1Ud9VFdQvFbHyAo8MmcTiRa7pR5Thq9F/UlMEXfrSY+7OHqAS2aUrXb
	 NaWfQVAiYPF24wiP09R77Wpx2LPSBXM9S2EmxvBquTMzM0BSjJ80sEUlKR73YxSm0rp6l
	 la22K+1CDsHlVd4Xj6hrKn+v30K3LWAkGDi2bPPH636Mob3yL62Vtg1PMYo4j3e68nQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lc94v8gt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85728606A32F
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 01:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85728606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lc94v8gt
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-56d3169ad31so56486b6e.1
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 17:54:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796954061; cv=none;
        d=google.com; s=arc-20260327;
        b=CGhyhtacZ3TCPiYo09+QasNBwgf4XJTo7afRTKLL4BSnwYWOBoS1SB+b+ugt2NQCAF
         CSqIvxLWi8qJGcD/YrPBSxb8ritaJY5/ozfMkqtB51ZAgQ+Moqp2cgcJb3ggCRE99Mte
         CfZU4QCQqeE+fdEC9rsXd5kys4kO58E9hQiooQOUBye1lfsAkPNluVKRQCMASKLa596E
         k6ckTYolL43YHjh0AdFDoKyNtcS/7z8kXmy/ngoHMKtar1gJ1K8lPnzsSFyAxgi0XRom
         BaaFrArIKj7vd06lVr67YMgLoOyCF07Kgh0jgjK7KZ4joy+Z/7WjjaFkANLeTrZjmPOR
         q9Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=g4XaHCMkMPmn3tex6Dg9T8oURL0R52FCL9SaThfjia8=;
        fh=Gv5JV6+jrl+P89DAjuz3BCt/vZoUHxo/a3ZFkB4207I=;
        b=YCCaJM/+1szwad0x1dA+kdLYV6iKBATBeQ/J/i+zL79SXwZKKnwcd9wLWkHX9BZAFW
         CSsqX3CBPyH0tOM49rfIoQMVLl1c3a0hvtlz3m8xbalHA8wb/hYSRartrGxuwTIRbNfc
         cjTGljV8q2wcsZsBxdgwRUxwrm4vwtUeFQCnkj1b5qUatBeYwSjgZz4NBhmxn8Y8ZbSs
         YQrAuqR+G/PaBS1BtvzHTG47p1EF7kkRITl9ki+u+RqgpxJyVkLTnv7CjzxNZVoEx3ms
         +6nisxDBNYkTM3zkhveaJ0baU3//yTcFbKVDi4fFLoZTG2RH5SVoW0b7eqUH+YYccdgX
         0J2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954061; x=1797558861; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g4XaHCMkMPmn3tex6Dg9T8oURL0R52FCL9SaThfjia8=;
        b=lc94v8gtAV31L6XQbWbcj10ROevON+rofSXu13JHc5Rg+2JViQePRQvMGJHZMNrpYJ
         d+92uzXik5fIaQVwOdGJjrPmGrM9elJ5J+OdiYNZjT127a/Eu/2tI41PEGR6UKG2GTfu
         cz5AbtbJM4jTU/eEszLeDiXBW8cexBTickk0mu6yxIxNb3AEfDrM/2q6TSRRN2Gc/x7i
         6yukiIa3RLxZU3lDWlFpRZB7vAUV2DK9eIFvBD+8leTkBEwdVz96T8vTKhFNFlFNkzl8
         sQmVIS9ehmf6osJxsxMNZaTVQ5IESnUOmekzvmdQnNjEJPEEq0kSypxlbXJwne4yJ1+e
         eA8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954061; x=1797558861;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g4XaHCMkMPmn3tex6Dg9T8oURL0R52FCL9SaThfjia8=;
        b=ih9KxU/u4NbVmCZoMkN+GRXOYto3+IgFOvB0reIv40gk0JPYAfV44qaQALQH3hneGg
         NrFHz3tiQ7jBj6DUBtQsh84UxZlFmfBuNXNd7ooR7o3BptgqsIIa/2N94aIYCsmJuHDe
         AGgdQgzH8vF4JXxHUzBO/mugBt5dvyEbAPTfQZqpheVaTDGe4C9mf7YxRyEgAs9E6pV8
         cBn0gQvSOgePjgoCh1kFiEudc6oYTCwyxSBUvj+cOKB9TBVcF+P1qJLWTzg1F3eOgeEn
         mRoWWInNdwbVHDtvDrw2eIAi22pG+TyUS/iAXMPmqBZDLIhOho4jamSuOiZweySLUhUA
         Gh8A==
X-Forwarded-Encrypted: i=1; AL+hErE3aZEcsHpMHNLNKjq+WctF7WmY8t5yTt8PcwdKB6yqwZeYJ8oDf9LDzw//bMtHDXatIhmXXefoE60=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zKm3nhRn8zHH9ZoFFT7i92gRStc34C0EnSoUj1IrLHFSixdZK
	r2aF0VTIgUhzPJ9XwYxVvg14CQPTtG+0EtB28UW0hf45kTixKhZJfHgfv33WZYAmqhOc0KnlK8n
	vDbzng4ZA01zPF50UvQZPjRY8wRCztX4=
X-Gm-Gg: AZFdTZey19VxeXSOKEfQDMj9JpMGAwzajUNsbnBrLfl6lLbWbRyEQgfCg5VLrj+mlu6
	q+WLbdjZMDZBQZsHkT2wWyKYjlL0Bvf7IZMv4iCv5n+TeK8VxWM62CAcSTzda+VueIBgNkUZfzt
	Vkvtm2HNBChdzJtw6RFToK+Limx5Q5Kwesg1+hxCHhodfn0C2jAo8v9n2JUf4BCM3VcPfkKn164
	4LKP/JsBFkJE/s2SrYgJ5bbxYf7iUjdnr3KsCC0NpuosXbiDLiQwQGYPLsVJDxaMtDYybbmHGhg
	pnpWvQ7MC1aNhxhH/ULLwVA2eTxT0KKjkgRMv7HCKNsS+Mwf9PgCGl0YGF5L1b32fMbXGK3PZB3
	1uT8z8mWDNBUcQ3OAIHfBa9Gym8qAK5JShYjbP3Mm3K0Bp5roQecEoFI8rdWHWZlc2bbELCdhxq
	+AcXHUGXQQqRDw7cFf23OF/hrJe82k/+N0kLN7LdJh8GYVur8tlH/r
X-Received: by 2002:a05:6808:5181:b0:4d6:90d4:6bb with SMTP id
 5614622812f47-57fc635a3admr1244678b6e.45.1796954061384; Thu, 10 Dec 2026
 17:54:21 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 10 Dec 2026 17:54:09 -0800
X-Gm-Features: Aa3M54pCua9SEU-0s_e17FL6wQ8XcmNs1tJZXfd1Am5UX9JoIbX3uegXSVJrBJs
Message-ID: <CAGEkeHeStaV2ZMM3xbAG7Q8DSQaEwTbs8dXvKb1ELh7sG-9Thg@mail.gmail.com>
Subject: Re: [PATCH] usb: gadget: u_os_desc: fix heap overflow in usb_ext_prop_put_name()
To: piyus@iiitd.ac.in, nkapron@google.com, gregkh@linuxfoundation.org, 
	linux-usb@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, kapil@presceralabs.ai, 
	andrzejtp2010@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 08:19:00 +0530, Piyus Kedia <piyus@iiitd.ac.in> wrote:
> When the USB host asks a gadget for the MS OS extended properties of an
> interface, fill_ext_prop() writes them into a 4096-byte buffer.  For
> each property it calls usb_ext_prop_put_name().  That function converts
> the name to UTF-16 into a slot of pnl bytes, NUL included.
>
> [...]

Reviewed-by: Hungyu Lin <dennylin0707@gmail.com>
