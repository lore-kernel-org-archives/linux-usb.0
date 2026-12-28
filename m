Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798487163;
	b=PVgW2zwWMAveGTw7fRaOzos9qA5bp15q9iwjvBGyNTfVRQVnV4wXQMxxuYTdMpjhq3ek
	 smArzuflj/RsqploTAWZVcvXBPSUciA4kGP8JFZAXzKCcHKh+hjcSPlzZ7J60vsh7PfkA
	 X+EdndGkUUey4yheqY77646X3VKncMeTUteNXuVVmlUb78g91DU2qIu1CslftgUfWQ092
	 5ho4WmufXyL6gARJwpsnyvCHSuyTKQ08c5ot+CvBrQeZR8bn6/b9GUgfCJDAMaJ3Qffq3
	 dk1aKHWtK2ySQKtu/1sy5T1WpLSVHH7X5D/9bAlJ97Mi+71X8owy630MmxGut9uVMiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OIwi18XHp+frt3d739Q3b3Mtow9OpEvuF3/RBlOPg64=;
	b=Hu49SAV7MRqI71AxF8Ey/uar1dNvtZLbUZkmU7XbWsRwCtC63tzY5Fr4Gxm3zj3bsuV7
	 RahlzARL4EUeEl0hQZ9xe7v4RV4DM9QgKlqL3g/wzaZL2Qjb0323wPXbPkuZ5aKEuX6kR
	 dLX3logbIuKN4GDv+k/xNAprVy3nJ/TmL1q4y+0AAg+ifWI2aWFNLvSarfLKOYhpe91Uu
	 S/CIamAU8gkkc1I1BiWmO2c/fvnKpXPqhv4fGe96xSbbrUQ53w6Cs9pIWRFeYVOC6TQld
	 QY66Xu8pDI7F2c2pWoJ0TuxRW4DPqbqBSmi+/dSgTg2YniOmGZ+Nm9tbC/9GC+j0h+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BncpAxKc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05486606A684
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 19:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05486606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BncpAxKc
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-51484a13149so3947693fac.0
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 11:46:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798487162; cv=none;
        d=google.com; s=arc-20260327;
        b=RZdh2u0TCEvibTjR5CYcaFLX2STtxf3vwidoEKF7yHC07h9ywjCTz0pzZPcxxTHe47
         mIoLtkAzwaTGS+annPj2YGWOgxGuAF5oen44pgl4uEGHSeIMJWWTo79V5UfDwKGbEf7X
         vtMDAUyiA43uUxGYafma9phwwSByGwAP9ROvv6x6avwtHwMzfAQlL0UR6fjgjuV9apT3
         NevGGo9N7yDaIa/mmNba+udgGecSqUgJrP8OdqKqrXaJ0oeablu3CRhGjBnLWu11MW/I
         K+kBR7iPOlenLKN8XkYp/1jSBPwnDz467UFRYCVnhpZoLXXnfUX17d4AXWnZrMy7WoTq
         XPnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OIwi18XHp+frt3d739Q3b3Mtow9OpEvuF3/RBlOPg64=;
        fh=SdDim3pVhHQ/GjgMvxpk2tkyYRCZxjz/vzW6z0Oz0Ss=;
        b=S5Sl+5Qhj9GykOwiZDnhDGtsFOXyZS59jMPQQk69yEeQ5v9CCKIEoiQhDu8fzFdIWn
         Te/lnjeeYY8Sj3BPlcwFOxYFuyWw7yl/BjwKxeTsAyQimR0vI2NRFLX3jBSh9bJ64vFU
         +SzuUL+s3HAdCrKnSi2XPtJ2IE4YfmmNgojCVD1xajBy81UAERXCp9joiHGiLhMJYch2
         uTG/PLk3wpP1CSod1woGmZ49nEDWD3FDohIReTGx54+JLiC1I/EyBnZTxdkETFOti/uj
         y2tkBuGxWaV/27TobCY4BBHRlIv2Apv9z8INLHe9SseRtvPvdteMZ+6lUH0dPvm0c9Pe
         88cA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798487162; x=1799091962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OIwi18XHp+frt3d739Q3b3Mtow9OpEvuF3/RBlOPg64=;
        b=BncpAxKcEgojJ1smy2f/l1j/1FC5tryRVWe7B9utx2sA/Ra5wF650goqRohx3VS9cv
         mUO0VxII+wvufLbEVaqT9SXm4EljBWmYFzC1kmoL1c2Be/Vc7m00RQxhOA4odtLcVWAA
         FEfIm7w0B0r5pWlpkkW5/ebvK/ApSIOleh07RHVfHTEh1ehFWR672jAbjVcO5Vz0gktA
         n4bQXV1+BvysPTh6HN31VWYlk49qW2YJsa9cefdVC+S3FkH3WfZkfGQPQ2TfDDDpT250
         VJGOoQdyskf1jvBV21MEUFtW+t9XyWPHfBHOwvXCc8etGtzxNt9dbwFtQc8FNzui1YIX
         Ow8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798487162; x=1799091962;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OIwi18XHp+frt3d739Q3b3Mtow9OpEvuF3/RBlOPg64=;
        b=pCpmEiTbmqZy+1LntresgeEUjb7aR+NitwfRpM0UGurSxsdzoPiVkm2aJHoGAXOuLX
         fiDThV3s9ok5tteQUn/s9UANrwPu9PUexn3GqAdTO4WErGTVxkoq6bQS8z6tqgQ6F21v
         vzdwKkklCI4u2rMxgrNH9BgaLwMMA/Tp2uEfiy1zj2wHVVPxOoyosr0rTvGEyZxeU25R
         5wRbvOh/M+iPNnc+qrbIsoiGVd26d1u9yYMV8mHivJZMf0g10zjFgENxfUIV9aGoKj0e
         Cxv465YL6FEWIJkKO4KlT3moHvfTzPk+KuZCvJ+ioAniXjeYpkjln0otfDQZNg9Lxs6j
         7UVg==
X-Forwarded-Encrypted: i=1; AL+hErE+9ewDEUTh8EkVvIqJAVXUBmsjxcVf4jolB+aEyQ96/pMByNHQL1pmVgg0YGn9XK9qrCmr4/PsYAU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHeREhEU/yXde69LWdFQLGgGVc+jNQSzyqdJE6OpAjlhqi2AjH
	r+meTHMO2fyB9eSNsQGv9EgEOWEXY0Nk6yeMiVd6HsbSzzoZ3483TKWIgxtYjg8PGXuySH+cH0l
	NSC4f5GAXMTEPrKdS5MsBMaxqh/lglmKWlH9TLD+I
X-Gm-Gg: AZFdTZdKsyJqJgVc8ZWUipXTnieowvFFo0lOlXkJ34gQPoDCNNGJv/hF22S1vHzbXpr
	icBk8tSS6heTr/dqFPZD5zgOzrCtj5USsc/71hYrGWd+obuPOOLZVTJSVUVzWeDfIewSA9faMQ0
	vGYQdLw0MQkbTgyKTe49+uXfGRp3/kIS8WKAsSCqeo4iyE+XVNh5/wh1uLaPc74aIHWVfCYjUPF
	twxxuFsw6jhrwmHbM4gwE32YwnRP/7IcxhN8wiHW4oEDPlypN+fKu2mhMwcmk4qu9AaVgq5a4qN
	ijvueO+IuCEwM4/RQAfa/65guPBL8gp7OzBavpW0PPWl9K9Y8NAJO0A5/dgiMpqI4a7LAZhg5x/
	Xo/bNsTP4q4cem3Nog/fZFwKHJiaJYy2GWhogtY59pmd6pCpABFDegYbSGRkjvlqryKMbfu8KNf
	aU30I4o0pki/5R
X-Received: by 2002:a05:6808:1246:b0:4f1:5068:b93b with SMTP id
 5614622812f47-5892cc7a78dmr14261086b6e.14.1798487161273; Mon, 28 Dec 2026
 11:46:01 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALzBnUGvtb=xTSPQAvQzaNgct0YnTxuU60w2ETpgVq_TbrSY1w@mail.gmail.com>
 <tencent_77B3291DAE3F6DA12F73315C53EC01514E0A@qq.com>
In-Reply-To: <tencent_77B3291DAE3F6DA12F73315C53EC01514E0A@qq.com>
From: RD Babiera <rdbabiera@google.com>
Date: Mon, 28 Dec 2026 11:45:50 -0800
X-Gm-Features: Aa3M54odZGh-mPTdD74kUV3zenHnkeEDPSgBpvJ5r7_KoE1llX4rzsjrSHsIJvs
Message-ID: <CALzBnUHJ4Wa0_09F7BeuW4E8GA-1-N-PszSn9sU2Pa5x_fExUQ@mail.gmail.com>
Subject: Re: [PATCH v2] usb: typec: tcpm: fix the SVID used to resume Discover Modes
To: Zhang Hewei <memoriaru@foxmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, linux-usb@vger.kernel.org, 
	badhri@google.com, gregkh@linuxfoundation.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 6:27=E2=80=AFAM Zhang Hewei <memoriaru@foxmail.com>=
 wrote:
>
> tcpm_vdm_discovery_work() repeats the step of the Alt Mode discovery
> which was interrupted when the port enters a ready state again. Two of
> its steps build the Discover Modes Message with the SVID list of one
> entity and the index into the list of the other:
>
> - In VDM_DISCOVERY_PARTNER_MODES the Message goes to the port partner
>   over SOP, but the SVID is taken from modep_prime->svids[] (the list
>   reported by the cable plug) with the partner's svid_index.
> - In VDM_DISCOVERY_CABLE_MODES the Message goes to the cable plug over
>   SOP', but the index into the plug's list is the partner's svid_index.
>
> The SVIDs of the cable plug are only discovered once all modes of the
> partner have been enumerated, so the plug's list is still empty when
> the first case runs: the partner is asked for the modes of SVID 0x0000,
> which it did not report. The partner answers with NAK, and the NAK
> handler moves on to the next SVID, so the modes of the partner SVID
> whose discovery was interrupted are lost. In the second case, unless
> the two indexes happen to be equal, the plug is asked for a SVID other
> than the one whose discovery was interrupted. If that SVID is in the
> plug's list, the modes it returns are stored under the interrupted
> SVID, as svdm_consume_modes() takes the SVID from the local list;
> otherwise the SVID sent is one the plug did not report, and the modes
> of the interrupted SVID are lost. If the partner reported the maximum
> number of SVIDs, the index also points past the end of the svids[]
> array.
>
> Both cases are reached when the port returns to a ready state with
> mode discovery in progress at that step, for example after a Soft
> Reset from the partner or from the plug, or after tcpm_ams_start()
> refused to start the DISCOVER_MODES AMS because a non-interruptible
> AMS was in progress and the Message was dropped, which is the
> situation the discovery work was added for. The first attempt of each
> step is built by tcpm_pd_svdm() and tcpm_handle_discover_mode(), which
> use the list and the index of the same entity. Do the same here.
>
> Found by code inspection.
>
> Fixes: 205dc9cb39f5 ("usb: typec: tcpm: implement retry mechanism for Dis=
cover Identity VDMs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhang Hewei <memoriaru@foxmail.com>

Reviewed-by: RD Babiera <rdbabiera@google.com>

> ---
> Changes in v2:
> - Keep the assignment to msg[0] on one line in both cases, as
>   suggested by RD Babiera.
>  drivers/usb/typec/tcpm/tcpm.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.=
c
> index bf7fd63..a7703e4 100644
> --- a/drivers/usb/typec/tcpm/tcpm.c
> +++ b/drivers/usb/typec/tcpm/tcpm.c
> @@ -7401,8 +7401,9 @@ static void tcpm_vdm_discovery_work(struct kthread_=
work *work)
>         case VDM_DISCOVERY_PARTNER_MODES:
>                 /* Not all modes have been discovered yet */
>                 if (modep->svid_index < modep->nsvids) {
> -                       msg[0] =3D VDO(modep_prime->svids[modep->svid_ind=
ex], 1, svdm_version,
> -                                    CMD_DISCOVER_MODES);
> +                       u16 svid =3D modep->svids[modep->svid_index];
> +
> +                       msg[0] =3D VDO(svid, 1, svdm_version, CMD_DISCOVE=
R_MODES);
>                 } else if (tcpm_can_communicate_sop_prime(port) && tcpm_c=
able_vdm_supported(port)) {
>                         tx_sop_type =3D TCPC_TX_SOP_PRIME;
>                         svdm_version =3D typec_get_cable_svdm_version(typ=
ec);
> @@ -7434,10 +7435,11 @@ static void tcpm_vdm_discovery_work(struct kthrea=
d_work *work)
>          */
>         case VDM_DISCOVERY_CABLE_MODES:
>                 if (modep_prime->svid_index < modep_prime->nsvids) {
> +                       u16 svid =3D modep_prime->svids[modep_prime->svid=
_index];
> +
>                         tx_sop_type =3D TCPC_TX_SOP_PRIME;
>                         svdm_version =3D typec_get_cable_svdm_version(typ=
ec);
> -                       msg[0] =3D VDO(modep_prime->svids[modep->svid_ind=
ex], 1, svdm_version,
> -                                    CMD_DISCOVER_MODES);
> +                       msg[0] =3D VDO(svid, 1, svdm_version, CMD_DISCOVE=
R_MODES);
>                 } else {
>                         goto unlock;
>                 }
> --
> 2.39.5 (Apple Git-154)
>
