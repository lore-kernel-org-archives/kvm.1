Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795871859;
	b=GK/XEmAPWFRIG7gc2dIFftDpF1gnulDeRCXHlfk998++u4xjZhX95Q4GVY8oUF+kWUGB
	 V/fMd7OdSQMrKjkOPNhMMkRTwyaNYyeyDiAwVWSkADmvkbcSCN3BR6sG/j67vFnEKJ/iW
	 T81/6ht8gN7FJxbHc6V0J0dKL3y//+oIFsr06zcjkZ32fPX0PFv2gOIZmmJeov0N8MheN
	 q9sfpyoVtPyviVSEg2PU97EEArUMLM2lK93ES+TQsMWFIYNzYPf1uTigzyVezk5l+TXuZ
	 4LVbO2uOEAFmzDLUiaau2Gqz6tl8wJQQ98bXeig0nj+kFBoBx/WxRPsQvO+AeLLdo3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795871859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=S0GFwwrmJhga3R7OxlWrI+x6aHk28V7QKxhtZCFO+7g=;
	b=e6o4eX/iwYIU3VRZJ1q8me0Ux0JDUbIh/Er3qUuiWptlxZzxSCVAGiwPTupKuJdsqOyJ
	 /vfUonJnefr1zX8/kHYSMmaSKNxf6ukDMb8b15P5OM3U9imlJs/Qf3Q0uU+IFFKTzyq8e
	 fHHfRU7MLr7Enu1vh718uP7GYqIeu39cYMpq11DNx8+cFGPnIsITU8vg4J9bIuMXKSTMh
	 oqAErSp9+rGpyDeUKNMDz/Dxsw1LgWpnwwqjk/AP6Dmiv00vmMsPb6b4bFaIpPM4XnQow
	 UqRJvnEJV5jeoYjX/WTau8tV4emzTVHEeDB1llLKlKVF+GZw+NO+jqaVxdJ8aUnTOFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfT67Tho;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D552606A31C
	for <kvm@vger.kernel.org>; Sat, 28 Nov 2026 13:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D552606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfT67Tho
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso5487393a91.2
        for <kvm@vger.kernel.org>; Sat, 28 Nov 2026 05:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795871859; x=1796476659; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S0GFwwrmJhga3R7OxlWrI+x6aHk28V7QKxhtZCFO+7g=;
        b=YfT67ThoIND75YWsOXCtbQqYB+IMulBlqdM5kRmiU3AoxRL+9giIhMKORZtPAtHIoM
         tdO6XKp05gKjPAAbioiPEyAcMhkA2ZpFWVvloeKvOMNpg9c5MavCa5rS2IMdHwKF07HQ
         JVjA3vxKZQ2t2HoUYctKifsiYUxmeEA06s+620B7OaMZ06t09g5sja+AE8k5UlwuWjmQ
         WnG1TYRdbEsDIPSByBivH0egzaoGaM3AArDeq8VqqRlufWtWAGp/Zt0/p5+Tr+yTtB9r
         FHJxifw2w7AIwRBx2mJqNaS47vPxW+50Xjxjtfaves478XsmgXEWGt7b/PjT2V+MRxHY
         qFGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795871859; x=1796476659;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S0GFwwrmJhga3R7OxlWrI+x6aHk28V7QKxhtZCFO+7g=;
        b=y0BYswRtBhDs+AqrPqGz9AniCp5N/zMrEocLHLRVrV4DGqqBbnwEYr4UxeUugE3COK
         TmVkeeFrmISrPcS1bfhCSRuTuRaTE5b1boi/vlZXEoEed88zit/1oosdIsTQjhdSyIMI
         nn7uVfC7lHmeVVzlJ+fcX7vTk8oNOMgBeCTgpekxdu55XyJJePu//+xl4e7oHPV0hhX5
         fMciCzm+CibMr7eceCknRhYj4/cgRifeYbYXHj4OcFHmwOyzfJXSzS5HvDye9tPIszdG
         XM2LEaMenZtosvLWw7H/ynDn9MDiyKnRlqLBu99wEiCn5K9GP3NoqyvO4aefRYnn+pNg
         YG8Q==
X-Forwarded-Encrypted: i=1; AL+hErE3brrHHnadVPASXPhiuuUDIfR8JMOoZzWuenOuaxjU7biIXJ3GEg6APFwl8tfPXJbExlo=@vger.kernel.org
X-Gm-Message-State: APuU4Z94gtFuB8gJ7D6qaiSq6NLdR36/PviwGpzzAtcPKXXGSlV3/HDm
	ru2IOx5uXgOx/NWRr2kQMq1zBiq9GRpr70qweQ05SViNdruh4ck9SaGB
X-Gm-Gg: AZFdTZd0yEq2hym36wIHuNQahil5d51aSGpfvVGZjiGSIpB72iF3qM0Ag1G2DNqMbsc
	OYZyl8xPUblAmWW5hPwQmL8FUwfv7gtIss5QZpXWZUsru3keardi1jVJ0xtVNs7LnbTaWSI3wmr
	evFsrTQMHeVmt1pEwk3XRUgvu6qVOervCPShspIbPSUiTwkGjVtyH+jEE+JRJp4Vt+wzYncyjEL
	se/WTufcrlIOzUnKAxZPELITSMVlSVSdYyFs03TkCDQJKw4bWBcQ2WK9B8ZJY3bOh6OoPWh8/rC
	Fu2Y6dUM7x0bxSz+lzijkCqCz+4JRJII0NU1/Ue1NJu46k34URaITiTkOXWcaPCKeNR5PUr3ivK
	leKqUOWWhLc/qgeZ7yn1Og0BmX9Ol8COBUbnC7+LFLmKJeUmzF6Oqbrn0UaemJntIDpv99SBSyi
	pwfLkLlaqToOC+QaBPcW/Ndfljf+f4YNEdLsXRsYMXtZdp/mtpz3afCr60clFs+36+c3vWHmIw5
	GY87HKvJkpMeDbSNa/KiqCa3rVdGcFV3d66Mi6SXGm3QWDDr71yP1yK4DpMpN8D/d79GG+fae2+
	smn5SkUYzNUrxcWaV+PkJWxFZYIWCA==
X-Received: by 2002:a17:90b:560f:b0:3b4:60aa:9b74 with SMTP id 98e67ed59e1d1-3b460aaa7efmr21512719a91.65.1795871858755;
        Sat, 28 Nov 2026 05:17:38 -0800 (PST)
Received: from google.com ([118.150.148.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b6fe711sm19306724a91.1.2026.11.28.05.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 05:17:37 -0800 (PST)
Date: Sat, 28 Nov 2026 21:17:33 +0800
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, qemu-block@nongnu.org,
	kvm@vger.kernel.org, Peter Maydell <peter.maydell@linaro.org>,
	Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Alistair Francis <alistair@alistair23.me>,
	Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
	=?iso-8859-1?Q?Marc-Andr=E9?= Lureau <marcandre.lureau@redhat.com>,
	bin.meng@processmission.com, tangtao1634@phytium.com.cn,
	Chao Liu <chao.liu@processmission.com>
Subject: Re: [RFC PATCH 01/20] hw/char/dw8250: implement the UART status
 register
Message-ID: <awrUbRVDRJWkfjD1@google.com>
References: <cover.1794555588.git.w-yf22@mails.tsinghua.edu.cn>
 <b5f1bddaaa4e4d16aaba94267475140c8e6be74b.1794555589.git.w-yf22@mails.tsinghua.edu.cn>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b5f1bddaaa4e4d16aaba94267475140c8e6be74b.1794555589.git.w-yf22@mails.tsinghua.edu.cn>

On Fri, Nov 13, 2026 at 05:47:35PM +0800, Yifan Wang wrote:
> From: Chao Liu <chao.liu@processmission.com>
> 
> The Rock 5B machine runs a vendor U-Boot and Linux that read the UART
> status register to check the transmitter and FIFO state. Implement the
> register.
> 
> Signed-off-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
> ---
>  hw/char/dw8250.c | 43 +++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 43 insertions(+)
> 
> diff --git a/hw/char/dw8250.c b/hw/char/dw8250.c
> index 50baeae62c..4f9a8ea989 100644
> --- a/hw/char/dw8250.c
> +++ b/hw/char/dw8250.c
> @@ -6,6 +6,7 @@
>   */
>  
>  #include "qemu/osdep.h"
> +#include "qemu/bitops.h"
>  #include "qemu/log.h"
>  #include "qapi/error.h"
>  #include "hw/char/dw8250.h"
> @@ -14,20 +15,62 @@
>  
>  #define DW_UART_REGION_SIZE 0x100
>  
> +#define DW_UART_USR   (0x7C >> 2) /* UART Status Register */
>  #define DW_UART_RE_EN (0xB4 >> 2) /* Receiver Output Enable Register */
>  #define DW_UART_DLF   (0xC0 >> 2) /* Divisor Latch Fraction Register */
>  #define DW_UART_CPR   (0xF4 >> 2) /* Component Parameter Register */
>  #define DW_UART_UCV   (0xF8 >> 2) /* UART Component Version */
>  #define DW_UART_CTR   (0xFC >> 2) /* Component Type Register */
>  
> +/* UART Status Register bits */
> +#define DW_UART_USR_BUSY BIT(0) /* UART busy */
> +#define DW_UART_USR_TFNF BIT(1) /* Transmit FIFO not full */
> +#define DW_UART_USR_TFE  BIT(2) /* Transmit FIFO empty */
> +#define DW_UART_USR_RFNE BIT(3) /* Receive FIFO not empty */
> +#define DW_UART_USR_RFF  BIT(4) /* Receive FIFO full */
> +
> +/* FIFO Control Register bits */
> +#define DW_UART_FCR_FIFO_EN BIT(0) /* FIFO enable */
> +
> +/* Line Status Register bits */
> +#define DW_UART_LSR_DR   BIT(0) /* Receiver data ready */
> +#define DW_UART_LSR_THRE BIT(5) /* Transmitter holding register empty */
> +#define DW_UART_LSR_TEMT BIT(6) /* Transmitter empty */

Aren't these standard 16550A register bits already defined in
hw/char/serial.c?

Regards,
Kuan-Wei

> +
>  #define DW_UART_UCV_VALUE 0x3332332A /* "323*" -> v3.23a */
>  #define DW_UART_CTR_VALUE 0x44570110 /* "DW" */
>  
>  static uint64_t dw8250_ext_read(void *opaque, hwaddr addr, unsigned int size)
>  {
>      DW8250State *s = opaque;
> +    SerialState *serial = &s->serial_mm.serial;
>  
>      switch (addr >> s->regshift) {
> +    case DW_UART_USR: {
> +        bool fifo_enabled = serial->fcr & DW_UART_FCR_FIFO_EN;
> +        bool thr_empty = serial->lsr & DW_UART_LSR_THRE;
> +        bool tx_idle = serial->lsr & DW_UART_LSR_TEMT;
> +        bool rx_ready = serial->lsr & DW_UART_LSR_DR;
> +        bool tx_empty;
> +        bool tx_full;
> +        bool rx_full;
> +
> +        if (fifo_enabled) {
> +            tx_empty = fifo8_is_empty(&serial->xmit_fifo);
> +            tx_full = fifo8_is_full(&serial->xmit_fifo);
> +            rx_full = fifo8_is_full(&serial->recv_fifo);
> +        } else {
> +            tx_empty = thr_empty;
> +            tx_full = !thr_empty;
> +            rx_full = rx_ready;
> +        }
> +
> +        return (!tx_idle ? DW_UART_USR_BUSY : 0) |
> +               (!tx_full ? DW_UART_USR_TFNF : 0) |
> +               (tx_empty ? DW_UART_USR_TFE : 0) |
> +               (rx_ready ? DW_UART_USR_RFNE : 0) |
> +               (rx_full ? DW_UART_USR_RFF : 0);
> +    }
>      case DW_UART_UCV:
>          return DW_UART_UCV_VALUE;
>      case DW_UART_CPR:
> -- 
> 2.53.0
> 
